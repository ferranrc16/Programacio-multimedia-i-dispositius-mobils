import 'package:flutter/material.dart';
import 'pokemon_card.dart';
import 'pokemon_model.dart';

class PokemonList extends StatelessWidget {
  final List<Pokemon> pokemons;
  final VoidCallback onRatingChanged;

  const PokemonList(this.pokemons, this.onRatingChanged, {super.key});

  @override
  Widget build(BuildContext context) {
    return _buildList(context);
  }

  ListView _buildList(BuildContext context) {
    return ListView.builder(
      itemCount: pokemons.length,
      itemBuilder: (context, index) {
        return PokemonCard(
          pokemons[index],
          onRatingChanged,
          key: ObjectKey(pokemons[index]),
        );
      },
    );
  }
}