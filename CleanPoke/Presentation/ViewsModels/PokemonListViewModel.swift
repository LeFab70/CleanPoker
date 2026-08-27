import Foundation
internal import Combine

@MainActor
final class PokemonListViewModel: ObservableObject {

    @Published var pokemons: [Pokemon] = []
    @Published var isLoading = false
    @Published var error: Error?

    private let getAllPokemonsUseCase = GetAllPokemonUseCase()

    func loadPokemons(offset: Int, limit: Int) async {

        isLoading = true
        error = nil

        do {
            pokemons = try await getAllPokemonsUseCase.execute(
                offset: offset,
                limit: limit
            )
        } catch {
            self.error = error
        }

        isLoading = false
    }
}
