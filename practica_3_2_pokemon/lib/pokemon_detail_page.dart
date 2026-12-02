import 'package:flutter/material.dart';
import 'pokemon_model.dart';
import 'dart:async';

class PokemonDetailPage extends StatefulWidget {
  final Pokemon pokemon;
  const PokemonDetailPage(this.pokemon, {super.key});

  @override
  State<PokemonDetailPage> createState() => _PokemonDetailPageState();
}

class _PokemonDetailPageState extends State<PokemonDetailPage>
    with SingleTickerProviderStateMixin {
  final double pokemonAvatarSize = 155.0;
  late double _sliderValue;
  late AnimationController _animController;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _sliderValue = widget.pokemon.rating.toDouble();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _floatAnimation = Tween<double>(begin: -6.0, end: 6.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Widget get addYourRating {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Card(
        elevation: 3.0,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 22.0, horizontal: 18.0),
          child: Column(
            children: <Widget>[
              rating,
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Flexible(
                    flex: 1,
                    child: Slider(
                      activeColor: const Color(0xFFD32F2F),
                      min: 0.0,
                      max: 10.0,
                      divisions: 10,
                      value: _sliderValue,
                      onChanged: (newRating) {
                        setState(() {
                          _sliderValue = newRating;
                        });
                      },
                    ),
                  ),
                  Container(
                    width: 44.0,
                    alignment: Alignment.center,
                    child: Text(
                      '${_sliderValue.toInt()}',
                      style: const TextStyle(
                        color: Color(0xFF1A1C24),
                        fontSize: 24.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12.0),
              submitRatingButton,
            ],
          ),
        ),
      ),
    );
  }

  void updateRating() {
    if (_sliderValue < 5) {
      _ratingErrorDialog();
    } else {
      setState(() {
        widget.pokemon.rating = _sliderValue.toInt();
      });
    }
  }

  Future<void> _ratingErrorDialog() async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Error!'),
          content: const Text('No puedes ponerle menos de un 5!'),
          actions: <Widget>[
            TextButton(
              child: const Text('Try Again'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  Widget get submitRatingButton {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFD32F2F),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14.0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        ),
        onPressed: () => updateRating(),
        child: const Text(
          'Submit',
          style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget get pokemonImage {
    return AnimatedBuilder(
      animation: _floatAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: child,
        );
      },
      child: Hero(
        tag: widget.pokemon,
        child: Container(
          height: pokemonAvatarSize,
          width: pokemonAvatarSize,
          padding: const EdgeInsets.all(12.0),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 6),
                blurRadius: 12.0,
                color: Colors.black26,
              ),
            ],
          ),
          child: widget.pokemon.imageUrl != null
              ? Image.network(
                  widget.pokemon.imageUrl!,
                  fit: BoxFit.contain,
                )
              : const Icon(Icons.catching_pokemon, size: 64, color: Colors.black26),
        ),
      ),
    );
  }

  Widget get rating {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const Icon(
          Icons.star_rounded,
          size: 38.0,
          color: Color(0xFFFFB300),
        ),
        const SizedBox(width: 6.0),
        Text(
          '${widget.pokemon.rating} / 10',
          style: const TextStyle(
            color: Color(0xFF1A1C24),
            fontSize: 28.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget get pokemonProfile {
    return Container(
      padding: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 32.0),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFD32F2F),
            Color(0xFFE53935),
          ],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32.0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          pokemonImage,
          const SizedBox(height: 16.0),
          Text(
            widget.pokemon.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (widget.pokemon.typePokemon != null &&
              widget.pokemon.typePokemon!.isNotEmpty) ...[
            const SizedBox(height: 8.0),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 5.0),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: Text(
                widget.pokemon.typePokemon!.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13.0,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.1,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFD32F2F),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text('Meet ${widget.pokemon.name}'),
      ),
      body: ListView(
        children: <Widget>[pokemonProfile, addYourRating],
      ),
    );
  }
}