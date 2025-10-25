abstract class PokemonDatasource {
  Future<List<Map<String, dynamic>>> getPokemonList( String limit );
}