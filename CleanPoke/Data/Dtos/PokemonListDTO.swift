//
//  PokemonResponseDTO.swift
//  CleanPoke
//
//  Created by Fabrice Kouonang on 2026-08-26.
//
import Foundation

public struct PokemonResponseDTO: Codable {
    public let count: Int
    public let next: String?
    public let previous: String?
    public let results: [PokemonDTO]
}

