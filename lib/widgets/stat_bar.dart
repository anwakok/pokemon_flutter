import 'package:flutter/material.dart';
import '../models/pokemon_detail.dart';

/// Stat Bar Widget - สำหรับแสดง Pokemon Stats
class StatBar extends StatelessWidget {
  final PokemonStat stat;
  final Color color;

  const StatBar({
    super.key,
    required this.stat,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    final maxValue = 255;
    final percentage = stat.baseStat / maxValue;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              stat.stat.name.replaceAll('-', ' ').toUpperCase(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: percentage,
                minHeight: 8,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation(color),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 40,
            child: Text(
              stat.baseStat.toString(),
              style: const TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
