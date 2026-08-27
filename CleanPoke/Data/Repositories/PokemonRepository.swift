import Foundation

protocol PokemonRepositoryProtocol {
    func fetchPokemons(offset: Int, limit: Int) async throws -> [Pokemon]
}

final class PokemonRepository: PokemonRepositoryProtocol {

    private let pokemonDataSource: PokemonApiDataSourceProtocol

    init(pokemonDataSource: PokemonApiDataSourceProtocol = PokemonApiDataSource()) {
        self.pokemonDataSource = pokemonDataSource
    }

    func fetchPokemons(
        offset: Int,
        limit: Int
    ) async throws -> [Pokemon] {

        let pokemonListDTO = try await pokemonDataSource
            .getPokemons(offset: offset, limit: limit)

        return try await withThrowingTaskGroup(of: (Int, Pokemon).self) { group in

            for (index, item) in pokemonListDTO.results.enumerated() {
                group.addTask {
                    let id = item.url
                        .split(separator: "/")
                        .last
                        .flatMap { Int($0) } ?? 1

                    let detailsDTO = try await self.pokemonDataSource
                        .getPokemonDetails(id: id)

                    let pokemon = PokemonMapper.map(
                        pokemonResponseDTO: item, pokemonDto: detailsDTO
                    )

                    return (index, pokemon)
                }
            }

            var indexedPokemons: [(Int, Pokemon)] = []
            for try await result in group {
                indexedPokemons.append(result)
            }

            return indexedPokemons
                .sorted { $0.0 < $1.0 }
                .map { $0.1 }
        }
    }
}
