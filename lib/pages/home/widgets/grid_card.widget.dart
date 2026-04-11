import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:rick_and_morty_app/models/character.model.dart';
import 'package:rick_and_morty_app/pages/details/details.page.dart';

class GridCard extends StatefulWidget {
  final CharacterModel character;

  const GridCard({super.key, required this.character});

  @override
  State<GridCard> createState() => _GridCardState();
}

class _GridCardState extends State<GridCard> {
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
        key: const Key("gridCard"),
        decoration: BoxDecoration(
          color: _backgroundColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                "${widget.character.id}",
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ),
            Expanded(
              child: Center(
                child: Image.network(
                  key: const Key("imageGridCard"),
                  widget.character.imageUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                widget.character.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
