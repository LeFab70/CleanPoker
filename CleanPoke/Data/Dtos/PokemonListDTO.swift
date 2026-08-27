//
//  PokemonResponseDTO.swift
//  CleanPoke
//
//  Created by Fabrice Kouonang on 2026-08-26.
//
import Foundation

struct PokemonResponseDTO: Decodable {
    let name: String
    let url: String
}

public struct PokemonListDTO: Decodable {
    let count: Int
    let next: String
    //let previous: String
    let results: [PokemonResponseDTO]
}

