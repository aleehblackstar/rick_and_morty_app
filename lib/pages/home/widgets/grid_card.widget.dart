import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/models/character.model.dart';

class GridCard extends StatelessWidget {
  final CharacterModel character;

  const GridCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key("gridCard"),
      decoration: BoxDecoration(
        color: Colors.teal, // cor temporária — vira dinâmica depois
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ID do personagem no topo
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              "${character.id}",
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ),

          // imagem centralizada
          Expanded(
            child: Center(
              child: Image.network(
                key: const Key("imageGridCard"),
                character.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),

          // nome do personagem no rodapé
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              character.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis, // "Rick San..." se for longo
            ),
          ),
        ],
      ),
    );
  }
}
