//
//  GetAllPokemonUseCaseTests.swift
//  CleanPokeTests
//
//  Created by Fabrice Kouonang on 2026-08-26.
//

import XCTest
@testable import CleanPoke

final class GetAllPokemonUseCaseTests: XCTestCase {

    private struct FakeRepository: PokemonRepositoryProtocol {
        let result: Result<[Pokemon], Error>

        func fetchPokemons(offset: Int, limit: Int) async throws -> [Pokemon] {
            try result.get()
        }
    }

    private struct DummyError: Error {}

    func test_execute_returnsPokemonsFromRepository() async throws {
        let expected = [
            Pokemon(id: 1, name: "bulbasaur", url: "https://pokeapi.co/api/v2/pokemon/1/", weight: 69, height: 7),
            Pokemon(id: 2, name: "ivysaur", url: "https://pokeapi.co/api/v2/pokemon/2/", weight: 130, height: 10)
        ]
        let sut = GetAllPokemonUseCase(repository: FakeRepository(result: .success(expected)))

        let pokemons = try await sut.execute(offset: 0, limit: 20)

        XCTAssertEqual(pokemons.map(\.id), expected.map(\.id))
        XCTAssertEqual(pokemons.map(\.name), expected.map(\.name))
    }

    func test_execute_propagatesRepositoryError() async {
        let sut = GetAllPokemonUseCase(repository: FakeRepository(result: .failure(DummyError())))

        do {
            _ = try await sut.execute(offset: 0, limit: 20)
            XCTFail("Expected execute() to throw")
        } catch {
            XCTAssertTrue(error is DummyError)
        }
    }
}
