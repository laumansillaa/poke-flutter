import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dev/modules/home/widgets/card_home_widget.dart';
import 'package:flutter_dev/modules/home/presentation/models/card_home_ui.dart';

class ListViewWidget extends StatefulWidget {
const ListViewWidget({super.key});
@override
State<ListViewWidget> createState() => _ListViewWidgetState();
} 

class _ListViewWidgetState extends State<ListViewWidget> {
  final Dio _dio = Dio();
  Map<String, dynamic>? pokemonData;

  @override
  void initState() {
    super.initState();
    _fetchPokemon();
  }

  Future<void> _fetchPokemon() async {
    try {
      final response = await _dio.get(
        'https://pokeapi.co/api/v2/pokemon?limit=30',
      );
      setState(() {
        pokemonData = response.data;
      });
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return  Padding(
        padding: const EdgeInsets.fromLTRB(16.0, 32.0, 16.0, 0.0),
        child: pokemonData == null
            ? const CircularProgressIndicator()
            : ListView.builder(
                itemCount: pokemonData!['results']?.length ?? 0,
                itemBuilder: (context, index) {
                  final pokemon = pokemonData!['results'][index];
                  // revisar esta implementacion
                  final cardHomeUi = CardHomeUi(
                    name: pokemon['name'] ?? 'Unknown',
                    image: pokemon['url'] ?? '',
                  );
                  return CardHomeWidget(pokemon: cardHomeUi);
                },
              ),
      );
  }
}