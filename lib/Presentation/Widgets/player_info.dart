import 'package:flutter/material.dart';

class PlayerInfo extends StatelessWidget {
  final String name, symbol;
  final bool isActive;
  final Color color;

  const PlayerInfo({super.key, required this.name, required this.symbol, required this.isActive, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: isActive ? color.withAlpha(10) : Colors.transparent,
        border: Border.all(color: isActive ? color : Colors.grey, width: isActive ? 2 : 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(symbol, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          Text(name, style: TextStyle(fontWeight: isActive ? FontWeight.bold : FontWeight.normal)),
          if (isActive) const Text("ХОДИТ", style: TextStyle(fontSize: 10, color: Colors.green, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}