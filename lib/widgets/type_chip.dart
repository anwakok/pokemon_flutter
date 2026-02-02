import 'package:flutter/material.dart';
import '../core/constants.dart';

/// Type Chip Widget - สำหรับแสดง Pokemon Type
class TypeChip extends StatelessWidget {
  final String type;

  const TypeChip({
    super.key,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final color = Color(PokemonTypeColors.getColorByType(type));

    return Chip(
      label: Text(
        type.toUpperCase(),
        style:
            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      backgroundColor: color,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }
}
