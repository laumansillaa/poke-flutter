import 'package:flutter_dev/config/dio/dio_config.dart';
import 'package:flutter_dev/modules/pokemons/infraestructure/domain.dart';

class PokemonDatasourceImpl implements PokemonDatasource {
  @override
  Future<List<Map<String, dynamic>>> getPokemonList(String limit) async {
    final response = await DioImpl().request(
      method: 'GET',
      url: 'https://pokeapi.co/api/v2/pokemon?limit=$limit',
      queryParameters: {'limit': limit},
    );
    return response.data;
  }
}
