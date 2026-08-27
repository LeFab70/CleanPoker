# CleanPoke

Petite app SwiftUI qui affiche un Pokédex en consommant [PokeAPI](https://pokeapi.co), construite pour pratiquer SwiftUI + Clean Architecture.

## Architecture

Le code est organisé en 3 couches, chacune ne connaissant que la couche juste en dessous d'elle :

```
CleanPoke/
├── Data/                    # Comment on va chercher / transforme la donnée brute
│   ├── DataSource/          # Appels réseau (URLSession)
│   ├── Dtos/                # Structs Codable qui matchent le JSON de l'API
│   └── Repositories/        # Orchestration DataSource -> Domain
├── Domain/                  # Les règles métier, indépendantes de l'API et de l'UI
│   ├── Entities/             # Modèles utilisés par l'app (Pokemon)
│   ├── Mappers/              # DTO -> Entity
│   └── UseCases/             # Une action métier = une classe
└── Presentation/             # SwiftUI
    ├── Views/                # PokemonListView, PokemonDetailView
    └── ViewsModels/          # État observable pour les Views
```

### Flux de données (afficher la liste)

```
PokemonListView
   -> .task { viewModel.loadPokemons() }
PokemonListViewModel (@MainActor, ObservableObject)
   -> GetAllPokemonUseCase.execute()
GetAllPokemonUseCase
   -> PokemonRepository.fetchPokemons()
PokemonRepository
   -> PokemonApiDataSource.getPokemons()      // liste (nom + url)
   -> PokemonApiDataSource.getPokemonDetails() // détails par pokemon (poids/taille)
   -> PokemonMapper.map(...)                   // DTO -> Pokemon
   <- [Pokemon]
```

Le détail au clic (`PokemonDetailView`) ne refait pas d'appel réseau : `PokemonRepository` a déjà récupéré poids/taille de chaque Pokémon pendant le chargement de la liste, donc l'entité `Pokemon` passée à `PokemonDetailView` via `NavigationLink` contient déjà tout.

### Injection de dépendances

`PokemonApiDataSource` et `PokemonRepository` sont chacun cachés derrière un protocole (`PokemonApiDataSourceProtocol`, `PokemonRepositoryProtocol`), injecté par le constructeur avec une valeur par défaut :

```swift
final class PokemonRepository: PokemonRepositoryProtocol {
    init(pokemonDataSource: PokemonApiDataSourceProtocol = PokemonApiDataSource()) { ... }
}
```

Ça garde un usage simple en production (`PokemonRepository()` marche toujours sans rien fournir) tout en permettant de substituer un faux objet dans les tests (voir `CleanPokeTests/GetAllPokemonUseCaseTests.swift`).

`PokemonRepository.fetchPokemons` récupère aussi les détails de chaque Pokémon **en parallèle** via `withThrowingTaskGroup`, plutôt que séquentiellement.

## Lancer le projet

Ouvrir `CleanPoke.xcodeproj` dans Xcode et lancer sur un simulateur iOS. Aucune dépendance externe (SPM/CocoaPods) : uniquement `URLSession` et SwiftUI.

## Tests

Cible `CleanPokeTests` (unit test bundle, hébergée par l'app `CleanPoke`). Lancer avec `Cmd+U` dans Xcode, ou :

```bash
xcodebuild -project CleanPoke.xcodeproj -scheme CleanPoke -destination 'platform=iOS Simulator,name=iPhone 17' test
```

## Limites connues / pistes d'amélioration

- Pas de pagination : `offset`/`limit` sont fixés en dur (0, 20) dans `PokemonListView`.
- `PokemonApiError` transforme toute erreur de décodage en `.invalidData`, ce qui masque la cause réelle pendant le debug.
- Un seul test (`GetAllPokemonUseCase`) — `PokemonRepository` et `PokemonListViewModel` n'ont pas encore de couverture.
