import 'dart:convert';
import 'dart:io';
import 'dart:async';

class Pokemon {
  final String name;
  String? imageUrl;
  String? apiname;
  String? typePokemon;
  int rating;

  Pokemon(this.name, {this.rating = 10});

  Future getImageUrl() async {
    if (imageUrl != null) {
      return;
    }

    HttpClient http = HttpClient();
    try {
      apiname = name.trim().toLowerCase();

      var uri = Uri.https('pokeapi.co', '/api/v2/pokemon/$apiname');
      var request = await http.getUrl(uri);
      var response = await request.close();
      var responseBody = await response.transform(utf8.decoder).join();

      Map<String, dynamic> data = json.decode(responseBody);
      imageUrl = data['sprites']['other']['official-artwork']['front_default'] ??
          data['sprites']['front_default'];
      typePokemon = data['types'][0]['type']['name'];
    } catch (exception) {
      imageUrl = null;
    } finally {
      http.close();
    }
  }
}