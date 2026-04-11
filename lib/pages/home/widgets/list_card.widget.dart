import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:rick_and_morty_app/models/character.model.dart';
import 'package:rick_and_morty_app/pages/details/details.page.dart';

class ListCard extends StatefulWidget {
  final CharacterModel character;

  const ListCard({super.key, required this.character});

  @override
  State<ListCard> createState() => _ListCardState();
}

class _ListCardState extends State<ListCard> {
  Color _backgroundColor = Colors.grey;

  @override
  void initState() {
    super.initState();
    _loadColor();
  }

  Future<void> _loadColor() async {
    try {
      final PaletteGenerator generator =
          await PaletteGenerator.fromImageProvider(
            NetworkImage(widget.character.imageUrl),
          );
      if (mounted) {
        setState(() {
          _backgroundColor = generator.dominantColor?.color ?? Colors.grey;
        });
      }
    } catch (e) {
      // mantém cinza se falhar
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetailsPage(character: widget.character),
        ),
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        key: const Key("listCard"),
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: _backgroundColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                bottomLeft: Radius.circular(15),
              ),
              child: Image.network(
                key: const Key("imageListCard"),
                widget.character.imageUrl,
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
                    Text(
                      widget.character.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.circle,
                          size: 12,
                          color: widget.character.status == "Alive"
                              ? Colors.green
                              : widget.character.status == "Dead"
                              ? Colors.red
                              : Colors.grey,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "${widget.character.status} - ${widget.character.species}",
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.character.gender,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                "${widget.character.id}",
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
