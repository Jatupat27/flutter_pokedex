import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String name;
  final String imageUrl;
  final int id;

  const DetailPage({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          name.toUpperCase(),
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Hero(
            tag: name,
            child: Image.network(
              imageUrl,
              width: 260,
              height: 260,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            name.toUpperCase(),
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Pokémon ID: #$id',
            style: const TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'This Pokémon information is fetched from PokéAPI.\n'
                  'Hero animation is used when navigating between pages.',
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
