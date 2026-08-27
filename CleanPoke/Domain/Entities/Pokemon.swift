//
//  Pokemon.swift
//  CleanPoke
//
//  Created by Fabrice Kouonang on 2026-08-26.
//

import Foundation

 struct Pokemon: Identifiable {
   let id: Int
   let name: String
  let url: String
     let weight: Int
     let height: Int
     var imageURL: String {
         "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(self.id).png"

     }

}
