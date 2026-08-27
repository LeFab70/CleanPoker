//
//  PokemonListView.swift
//  CleanPoke
//
//  Created by Fabrice Kouonang on 2026-08-26.
//

import SwiftUI

struct PokemonListView: View {

    @StateObject private var viewModel = PokemonListViewModel()

    var body: some View {

        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                } else if let error=viewModel.error{
                    Text(error.localizedDescription)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding()
                    
                }
                else {
                    List(viewModel.pokemons){
                        pokemon in
                        NavigationLink(destination: PokemonDetailView(pokemon: pokemon)) {
                            HStack{
                                AsyncImage(url: URL(string: pokemon.imageURL)) { image in
                                    image
                                        .resizable()
                                        .scaledToFit()
                                } placeholder: {
                                    ProgressView()
                                }
                                .frame(width: 100, height: 100)
                                VStack(alignment: .leading){
                                    Text(pokemon.name.capitalized)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Pokédex")
            .task {
                await viewModel.loadPokemons(offset: 0, limit: 20)
            }
        }
    }
}


#Preview {
    PokemonListView()
}
