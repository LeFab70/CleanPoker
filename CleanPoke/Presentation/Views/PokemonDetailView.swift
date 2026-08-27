//
//  PokemonDetailView.swift
//  CleanPoke
//
//  Created by Fabrice Kouonang on 2026-08-26.
//

import SwiftUI

struct PokemonDetailView: View {

    let pokemon: Pokemon

    var body: some View {
        VStack(spacing: 16) {
            AsyncImage(url: URL(string: pokemon.imageURL)) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 200, height: 200)

            Text(pokemon.name.capitalized)
                .font(.largeTitle)
                .bold()

            HStack(spacing: 32) {
                VStack {
                    Text("Height")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(pokemon.height)")
                        .font(.title3)
                }
                VStack {
                    Text("Weight")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(pokemon.weight)")
                        .font(.title3)
                }
            }

            Spacer()
        }
        .padding()
        .navigationTitle(pokemon.name.capitalized)
    }
}

#Preview {
    PokemonDetailView(
        pokemon: Pokemon(id: 1, name: "bulbasaur", url: "", weight: 69, height: 7)
    )
}
