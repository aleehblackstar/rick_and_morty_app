import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/models/character.model.dart';

class DetailsPage extends StatelessWidget {
  final CharacterModel character;

  const DetailsPage({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // imagem grande no topo
          Stack(
            children: [
              Image.network(
                key: const Key("imageDetails"),
                character.imageUrl,
                width: double.infinity,
                height: 350,
                fit: BoxFit.cover,
              ),
              // botão de voltar
              Positioned(
                top: 40,
                left: 16,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
              ),
            ],
          ),

          // informações do personagem
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // nome em maiúsculas + ID
                Center(
                  child: Text(
                    "${character.name.toUpperCase()} | #${character.id}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 16),

                // tags: status, espécie, gênero
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _tag(character.status),
                    const SizedBox(width: 8),
                    _tag(character.species),
                    const SizedBox(width: 8),
                    _tag(character.gender),
                  ],
                ),

                const SizedBox(height: 24),

                // localização
                const Text(
                  "Última localização conhecida:",
                  style: TextStyle(color: Colors.white70),
                ),
                Text(
                  character.location,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 16),

                // origem
                const Text(
                  "Local de origem:",
                  style: TextStyle(color: Colors.white70),
                ),
                Text(
                  character.origin,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 16),

                // episódios
                const Text(
                  "Quantidades de vezes que apareceu:",
                  style: TextStyle(color: Colors.white70),
                ),
                Text(
                  "${character.episodeCount} episódios",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // widget helper para as tags
  Widget _tag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white54),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: const TextStyle(color: Colors.white)),
    );
  }
}
