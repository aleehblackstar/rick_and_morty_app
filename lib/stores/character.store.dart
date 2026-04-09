import 'package:mobx/mobx.dart';
import 'package:rick_and_morty_app/models/character.model.dart';
import 'package:rick_and_morty_app/repositories/character.repository.dart';

part 'character.store.g.dart';

class CharacterStore = _CharacterStore with _$CharacterStore;

abstract class _CharacterStore with Store {
  final _repository = CharacterRepository();

  // página atual — começa na 1
  int _currentPage = 1;

  // lista de todos os personagens carregados
  @observable
  ObservableList<CharacterModel> characters = ObservableList();

  // lista filtrada — o que aparece na tela
  @observable
  ObservableList<CharacterModel> filteredCharacters = ObservableList();

  // controla o loading da tela
  @observable
  bool isLoading = false;

  // controla se está em modo grade ou lista
  @observable
  bool isGridView = true;

  // texto atual do filtro
  @observable
  String filterText = "";

  // busca a primeira página e inicializa a lista
  @action
  Future<void> getCharacters() async {
    isLoading = true;
    _currentPage = 1;

    try {
      final result = await _repository.getCharacters(page: _currentPage);
      characters.clear();
      characters.addAll(result);
      filteredCharacters.clear();
      filteredCharacters.addAll(result);
    } catch (e) {
      // imprime o erro no console para debugar
      print("ERRO: $e");
    } finally {
      // finally sempre executa — com erro ou sem
      isLoading = false;
    }
  }

  // carrega mais personagens ao chegar no fim da lista
  @action
  Future<void> loadMore() async {
    _currentPage++;
    final result = await _repository.getCharacters(page: _currentPage);
    characters.addAll(result);
    filteredCharacters.addAll(result);
  }

  // filtra por nome ou ID
  @action
  void filterCharacters(String query) {
    filterText = query;

    if (query.isEmpty) {
      // se não tem filtro, mostra todos
      filteredCharacters.clear();
      filteredCharacters.addAll(characters);
      return;
    }

    // tenta filtrar por ID (se o usuário digitou um número)
    // ou por nome (se digitou texto)
    filteredCharacters.clear();
    filteredCharacters.addAll(
      characters.where((character) {
        final matchName = character.name.toLowerCase().contains(
          query.toLowerCase(),
        );
        final matchId = character.id.toString() == query;
        return matchName || matchId;
      }).toList(),
    );
  }

  // alterna entre grade e lista
  @action
  void toggleView() {
    isGridView = !isGridView;
  }
}
