import 'package:flutter_dev/modules/home/infraestructure/datasources/pokemon_datasource_impl.dart';
import 'package:flutter_dev/modules/home/infraestructure/repositories/pokemon_repository_impl.dart';
import 'package:flutter_dev/modules/pokemons/infraestructure/domain.dart';
import 'package:riverpod/riverpod.dart';

final pokemonsRepositoryProvider = Provider<PokemonRepository>((ref) {
  
  final pokemonRepository = PokemonRepositoryImpl(datasource: PokemonDatasourceImpl());
  return pokemonRepository;
});




