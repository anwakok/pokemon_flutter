import 'package:flutter/material.dart';
import '../models/pokemon.dart';

/// Pokemon Card Widget - สำหรับแสดง Pokemon ในรูปแบบ Card
class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;

  const PokemonCard({
    super.key,
    required this.pokemon,
    this.onTap,
    this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(8),
        leading: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Image.network(
            pokemon.imageUrl,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.catching_pokemon, size: 40),
          ),
        ),
        title: Text(
          pokemon.name[0].toUpperCase() + pokemon.name.substring(1),
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          '#${pokemon.id.toString().padLeft(3, '0')}',
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
        trailing: GestureDetector(
          onTap: onFavoriteTap,
          child: Icon(
            pokemon.isFavorite ? Icons.favorite : Icons.favorite_border,
            color: pokemon.isFavorite ? Colors.red : Colors.grey,
            size: 24,
          ),
        ),
      ),
    );
  }
}
