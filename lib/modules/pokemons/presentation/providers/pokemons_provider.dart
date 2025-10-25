import 'package:flutter_dev/modules/pokemons/infraestructure/domain.dart';
import 'package:flutter_dev/modules/pokemons/presentation/providers/pokemons_repository_providers.dart';
import 'package:riverpod/legacy.dart';


final productsProvider = StateNotifierProvider<PokemonsNotifier, PokemonsState>((ref) {
  return PokemonsNotifier(pokemonRepository: ref.watch(pokemonsRepositoryProvider));
});


class PokemonsNotifier extends StateNotifier<PokemonsState> {
  final PokemonRepository pokemonRepository;

  PokemonsNotifier({required this.pokemonRepository}) : super(PokemonsState());

  Future loadPokemons() async {

    if (state.isLoading) return;

    final pokemons = await pokemonRepository.getPokemonList('10');

    if (pokemons.isNotEmpty) {
      state = state.copyWith(
        isLoading: false,
      );
    }

    state = state.copyWith(
      isLoading: false,
      pokemons: [...state.pokemons, ...pokemons],
    );
  }
}


class PokemonsState {
  final bool isLoading;
  final List<Map<String, dynamic>> pokemons;

  PokemonsState({
    this.isLoading = false,
    this.pokemons = const [],
  });

  PokemonsState copyWith({
    bool? isLoading,
    List<Map<String, dynamic>>? pokemons,
  }) {
    return PokemonsState(
      isLoading: isLoading ?? this.isLoading,
      pokemons: pokemons ?? this.pokemons,
    );
  }
}