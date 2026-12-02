import 'package:flutter/material.dart';
import 'pokemon_detail_page.dart';
import 'pokemon_model.dart';

class PokemonCard extends StatefulWidget {
  final Pokemon pokemon;
  final VoidCallback onRatingChanged;

  const PokemonCard(this.pokemon, this.onRatingChanged, {super.key});

  @override
  State<PokemonCard> createState() => _PokemonCardState();
}

class _PokemonCardState extends State<PokemonCard> {
  String? renderUrl;

  @override
  void initState() {
    super.initState();
    renderPokemonPic();
  }

  Widget get pokemonImage {
    var placeholder = Container(
      width: 96.0,
      height: 96.0,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF424242), Color(0xFFB71C1C)],
        ),
      ),
      alignment: Alignment.center,
      child: const Icon(
        Icons.catching_pokemon,
        color: Colors.white70,
        size: 36,
      ),
    );

    var pokemonAvatar = renderUrl == null
        ? placeholder
        : Hero(
            tag: widget.pokemon,
            child: Container(
              width: 96.0,
              height: 96.0,
              padding: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: const Color(0xFFD32F2F), width: 2.5),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6.0,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Image.network(
                renderUrl!,
                fit: BoxFit.contain,
              ),
            ),
          );

    return AnimatedScale(
      scale: renderUrl == null ? 0.8 : 1.0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutBack,
      child: AnimatedCrossFade(
        firstChild: placeholder,
        secondChild: pokemonAvatar,
        crossFadeState:
            renderUrl == null ? CrossFadeState.showFirst : CrossFadeState.showSecond,
        duration: const Duration(milliseconds: 600),
      ),
    );
  }

  void renderPokemonPic() async {
    await widget.pokemon.getImageUrl();
    if (mounted) {
      setState(() {
        renderUrl = widget.pokemon.imageUrl;
      });
    }
  }

  Widget get pokemonCard {
    return Positioned(
      right: 0.0,
      left: 44.0,
      child: SizedBox(
        height: 112,
        child: Card(
          elevation: 4.0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 12, left: 62, right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.pokemon.name,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF1A1C24),
                        fontSize: 22.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (widget.pokemon.typePokemon != null)
                      Text(
                        widget.pokemon.typePokemon!.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.black45,
                          fontSize: 11.0,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                        ),
                      ),
                  ],
                ),
                Row(
                  children: <Widget>[
                    const Icon(Icons.star_rounded, color: Color(0xFFFFB300), size: 22),
                    const SizedBox(width: 4),
                    Text(
                      '${widget.pokemon.rating} / 10',
                      style: const TextStyle(
                        color: Color(0xFF1A1C24),
                        fontSize: 15.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> showPokemonDetailPage() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return PokemonDetailPage(widget.pokemon);
        },
      ),
    );
    if (mounted) {
      setState(() {});
      widget.onRatingChanged();
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showPokemonDetailPage(),
      borderRadius: BorderRadius.circular(16.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 7.0),
        child: SizedBox(
          height: 112.0,
          child: Stack(
            children: <Widget>[
              pokemonCard,
              Positioned(top: 8.0, child: pokemonImage),
            ],
          ),
        ),
      ),
    );
  }
}