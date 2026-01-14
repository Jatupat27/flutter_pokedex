import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class PokemonService {
  int offset = 0;
  final int limit = 20;

  Future<List<Pokemon>> fetchPokemons() async {
    final url =
        'https://pokeapi.co/api/v2/pokemon?limit=$limit&offset=$offset';

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);

    List<Pokemon> pokemons = [];

    for (var item in data['results']) {
      final detailResponse =
          await http.get(Uri.parse(item['url']));
      final detail = json.decode(detailResponse.body);

      pokemons.add(
        Pokemon(
          id: detail['id'],
          name: detail['name'],
          image: detail['sprites']['other']
              ['official-artwork']['front_default'],
          height: detail['height'],
          weight: detail['weight'],
          types: (detail['types'] as List)
              .map((e) => e['type']['name'].toString())
              .toList(),
        ),
      );
    }

    offset += limit;
    return pokemons;
  }
}
