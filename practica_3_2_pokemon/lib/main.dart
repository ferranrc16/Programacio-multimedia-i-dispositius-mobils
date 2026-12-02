import 'package:flutter/material.dart';
import 'dart:async';
import 'pokemon_model.dart';
import 'pokemon_list.dart';
import 'new_pokemon_form.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My fav Pokemons',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFD32F2F),
      ),
      home: const MyHomePage(
        title: 'My fav Pokemons',
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Pokemon> initialPokemons = [
    Pokemon('Pikachu', rating: 10),
    Pokemon('Charizard', rating: 9),
    Pokemon('Gengar', rating: 8),
    Pokemon('Bulbasaur', rating: 7),
    Pokemon('Squirtle', rating: 6),
    Pokemon('Psyduck', rating: 5),
  ];

  String selectedFilter = 'Todos';

  List<Pokemon> get filteredPokemons {
    if (selectedFilter == 'Alto (9-10)') {
      return initialPokemons.where((p) => p.rating >= 9).toList();
    } else if (selectedFilter == 'Medio (7-8)') {
      return initialPokemons
          .where((p) => p.rating >= 7 && p.rating <= 8)
          .toList();
    } else if (selectedFilter == 'Bajo (5-6)') {
      return initialPokemons.where((p) => p.rating <= 6).toList();
    }
    return initialPokemons;
  }

  Future _showNewPokemonForm() async {
    Pokemon? newPokemon = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (BuildContext context) {
          return const AddPokemonFormPage();
        },
      ),
    );
    if (newPokemon != null) {
      initialPokemons.add(newPokemon);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.catching_pokemon, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              widget.title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFD32F2F),
        elevation: 2,
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white, size: 28),
            onPressed: _showNewPokemonForm,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2B2D3A),
              Color(0xFF1A1C24),
            ],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 14.0, 16.0, 8.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
                decoration: BoxDecoration(
                  color: const Color(0xFF353849),
                  borderRadius: BorderRadius.circular(14.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Filtrar calificación:',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedFilter,
                        dropdownColor: const Color(0xFF353849),
                        iconEnabledColor: Colors.white,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15.0,
                          fontWeight: FontWeight.bold,
                        ),
                        items: const [
                          DropdownMenuItem(value: 'Todos', child: Text('Todos')),
                          DropdownMenuItem(
                            value: 'Alto (9-10)',
                            child: Text('Alto (9-10)'),
                          ),
                          DropdownMenuItem(
                            value: 'Medio (7-8)',
                            child: Text('Medio (7-8)'),
                          ),
                          DropdownMenuItem(
                            value: 'Bajo (5-6)',
                            child: Text('Bajo (5-6)'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              selectedFilter = value;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: PokemonList(
                filteredPokemons,
                () => setState(() {}),
              ),
            ),
          ],
        ),
      ),
    );
  }
}