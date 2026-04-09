import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:rick_and_morty_app/stores/character.store.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // instancia a store aqui — ela vai viver enquanto a página existir
  final _store = CharacterStore();

  @override
  void initState() {
    super.initState();
    // initState é chamado quando a página é criada
    // é o lugar certo para fazer a primeira busca
    _store.getCharacters();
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

              // título
              const Text(
                "Rick and Morty",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // subtítulo
              const Text(
                "Procure pelo seu personagem",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 20),

              // campo de pesquisa com Key obrigatória do desafio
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

              // botão de alternar visualização
              Observer(
                builder: (_) => Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: _store.toggleView,
                    icon: Icon(
                      // alterna entre os ícones obrigatórios do desafio
                      _store.isGridView ? Icons.list : Icons.grid_view,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // lista ou grade — vamos construir em seguida
              Expanded(
                child: Observer(
                  builder: (_) {
                    if (_store.isLoading) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.green),
                      );
                    }

                    return const Center(
                      child: Text(
                        "Lista virá aqui...",
                        style: TextStyle(color: Colors.white),
                      ),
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
