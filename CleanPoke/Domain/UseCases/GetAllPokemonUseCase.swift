//
//  GetAllPokemonUseCase.swift
//  CleanPoke
//
//  Created by Fabrice Kouonang on 2026-08-26.
//

import Foundation

final class GetAllPokemonUseCase {

    private let repository: PokemonRepositoryProtocol

    init(repository: PokemonRepositoryProtocol = PokemonRepository()) {
        self.repository = repository
    }

    func execute(offset: Int, limit: Int) async throws -> [Pokemon] {
        try await repository.fetchPokemons(offset: offset, limit: limit)
    }
}
