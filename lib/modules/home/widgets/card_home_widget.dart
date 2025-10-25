import 'package:flutter/material.dart';
import 'package:flutter_dev/modules/home/presentation/models/card_home_ui.dart';
import 'package:flutter_dev/utils/capitalizeFirstLetter.helper.dart';

class CardHomeWidget extends StatelessWidget {
  final CardHomeUi pokemon;
  const CardHomeWidget({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.0,
      color: const Color.fromRGBO(255, 255, 255, 1),
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0.0),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              capitalizeFirstLetter(pokemon.name),
              style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w600,
              ),
            ),
            Container(
              width: 44.0,
              height: 44.0,
              decoration: const BoxDecoration(
                color: Color.fromRGBO(245, 245, 245, 1),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.pets,
                  color: Color.fromARGB(255, 166, 162, 162),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
