import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/models/character.model.dart';

class ListCard extends StatelessWidget {
  final CharacterModel character;

  const ListCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key("listCard"),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.teal,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          // imagem do personagem à esquerda
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15),
              bottomLeft: Radius.circular(15),
            ),
            child: Image.network(
              key: const Key("imageListCard"),
              character.imageUrl,
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // nome em negrito
                  Text(
                    character.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // status + espécie com bolinha colorida
                  Row(
                    children: [
                      Icon(
                        Icons.circle,
                        size: 12,
                        color: character.status == "Alive"
                            ? Colors.green
                            : character.status == "Dead"
                            ? Colors.red
                            : Colors.grey,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "${character.status} - ${character.species}",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // gênero
                  Text(
                    character.gender,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),

          // ID no canto inferior direito
          Padding(
            padding: const EdgeInsets.all(10),
            child: Align(
              alignment: Alignment.bottomRight,
              child: Text(
                "${character.id}",
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
