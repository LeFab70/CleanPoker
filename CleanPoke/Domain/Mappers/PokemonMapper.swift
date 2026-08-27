//
//  PokemonMapper.swift
//  CleanPoke
//
//  Created by Fabrice Kouonang on 2026-08-26.
//

import Foundation

final class PokemonMapper {

    static func map(
        pokemonResponseDTO: PokemonResponseDTO,
        pokemonDto: PokemonDTO
    ) -> Pokemon {

        Pokemon(
            id: pokemonDto.id,
            name: pokemonDto.name,
            url: pokemonResponseDTO.url,
            weight: pokemonDto.weight,
            height: pokemonDto.height
        )
    }
}
