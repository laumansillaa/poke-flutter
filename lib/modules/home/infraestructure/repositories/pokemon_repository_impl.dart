import 'package:flutter_dev/modules/pokemons/infraestructure/domain.dart';

class PokemonRepositoryImpl implements PokemonRepository {

  final PokemonDatasource datasource;

  PokemonRepositoryImpl({required this.datasource});
  @override
  Future<List<Map<String, dynamic>>> getPokemonList(String limit) async {
    return await datasource.getPokemonList(limit);
  }
}