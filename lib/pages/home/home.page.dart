import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:rick_and_morty_app/pages/home/widgets/grid_card.widget.dart';
import 'package:rick_and_morty_app/pages/home/widgets/list_card.widget.dart';
import 'package:rick_and_morty_app/stores/character.store.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _store = CharacterStore();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _store.getCharacters();

    // detecta quando chegou ao fim da lista
    _scrollController.addListener(() {
      final isAtBottom =
          _scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200;

      if (isAtBottom && !_store.isLoading) {
        _store.loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Rick and Morty",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                "Procure pelo seu personagem",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                key: const Key("Filtro"),
                style: const TextStyle(color: Colors.black),
                onChanged: (value) => _store.filterCharacters(value),
                decoration: InputDecoration(
                  hintText: "Nome ou identificador",
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 10),
              Observer(
                builder: (_) => Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: _store.toggleView,
                    icon: Icon(
                      _store.isGridView ? Icons.list : Icons.grid_view,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Observer(
                  builder: (_) {
                    if (_store.isLoading) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.green),
                      );
                    }

                    if (_store.isGridView) {
                      return GridView.builder(
                        key: const Key("gridView"),
                        controller: _scrollController,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 0.75,
                            ),
                        itemCount: _store.filteredCharacters.length,
                        itemBuilder: (context, index) {
                          final character = _store.filteredCharacters[index];
                          return GridCard(character: character);
                        },
                      );
                    }

                    return ListView.builder(
                      key: const Key("listView"),
                      controller: _scrollController,
                      itemCount: _store.filteredCharacters.length,
                      itemBuilder: (context, index) {
                        final character = _store.filteredCharacters[index];
                        return ListCard(character: character);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
