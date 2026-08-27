import Foundation

enum PokemonApiError: Error {
    case noData
    case invalidData
    case invalidResponse
    case invalidURL
    case unknown
}

protocol PokemonApiDataSourceProtocol {
    func getPokemons(offset: Int, limit: Int) async throws -> PokemonListDTO
    func getPokemonDetails(id: Int) async throws -> PokemonDTO
}

final class PokemonApiDataSource: PokemonApiDataSourceProtocol {

    func getPokemons(
        offset: Int,
        limit: Int
    ) async throws -> PokemonListDTO {
        
        guard let url = URL(
            string: "https://pokeapi.co/api/v2/pokemon?offset=\(offset)&limit=\(limit)"
        ) else {
            throw PokemonApiError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw PokemonApiError.invalidResponse
        }
        
        do {
            return try JSONDecoder()
                .decode(PokemonListDTO.self, from: data)
        } catch {
            throw PokemonApiError.invalidData
        }
    }
    
    func getPokemonDetails(id: Int) async throws -> PokemonDTO{
        guard let url = URL(
            string: "https://pokeapi.co/api/v2/pokemon/\(id)/"
        ) else {
            throw PokemonApiError.invalidURL
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw PokemonApiError.invalidResponse
        }
        
        do {
            return try JSONDecoder()
                .decode(PokemonDTO.self, from: data)
        }
        catch {
           throw PokemonApiError.invalidData
       }
        
        
    }
}
