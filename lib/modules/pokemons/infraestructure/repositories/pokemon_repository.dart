abstract class PokemonRepository {
  Future<List<Map<String, dynamic>>> getPokemonList( String limit );
}