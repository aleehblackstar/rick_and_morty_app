// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character.store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CharacterStore on _CharacterStore, Store {
  late final _$charactersAtom = Atom(
    name: '_CharacterStore.characters',
    context: context,
  );

  @override
  ObservableList<CharacterModel> get characters {
    _$charactersAtom.reportRead();
    return super.characters;
  }

  @override
  set characters(ObservableList<CharacterModel> value) {
    _$charactersAtom.reportWrite(value, super.characters, () {
      super.characters = value;
    });
  }

  late final _$filteredCharactersAtom = Atom(
    name: '_CharacterStore.filteredCharacters',
    context: context,
  );

  @override
  ObservableList<CharacterModel> get filteredCharacters {
    _$filteredCharactersAtom.reportRead();
    return super.filteredCharacters;
  }

  @override
  set filteredCharacters(ObservableList<CharacterModel> value) {
    _$filteredCharactersAtom.reportWrite(value, super.filteredCharacters, () {
      super.filteredCharacters = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_CharacterStore.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$isGridViewAtom = Atom(
    name: '_CharacterStore.isGridView',
    context: context,
  );

  @override
  bool get isGridView {
    _$isGridViewAtom.reportRead();
    return super.isGridView;
  }

  @override
  set isGridView(bool value) {
    _$isGridViewAtom.reportWrite(value, super.isGridView, () {
      super.isGridView = value;
    });
  }

  late final _$filterTextAtom = Atom(
    name: '_CharacterStore.filterText',
    context: context,
  );

  @override
  String get filterText {
    _$filterTextAtom.reportRead();
    return super.filterText;
  }

  @override
  set filterText(String value) {
    _$filterTextAtom.reportWrite(value, super.filterText, () {
      super.filterText = value;
    });
  }

  late final _$getCharactersAsyncAction = AsyncAction(
    '_CharacterStore.getCharacters',
    context: context,
  );

  @override
  Future<void> getCharacters() {
    return _$getCharactersAsyncAction.run(() => super.getCharacters());
  }

  late final _$loadMoreAsyncAction = AsyncAction(
    '_CharacterStore.loadMore',
    context: context,
  );

  @override
  Future<void> loadMore() {
    return _$loadMoreAsyncAction.run(() => super.loadMore());
  }

  late final _$_CharacterStoreActionController = ActionController(
    name: '_CharacterStore',
    context: context,
  );

  @override
  void filterCharacters(String query) {
    final _$actionInfo = _$_CharacterStoreActionController.startAction(
      name: '_CharacterStore.filterCharacters',
    );
    try {
      return super.filterCharacters(query);
    } finally {
      _$_CharacterStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void toggleView() {
    final _$actionInfo = _$_CharacterStoreActionController.startAction(
      name: '_CharacterStore.toggleView',
    );
    try {
      return super.toggleView();
    } finally {
      _$_CharacterStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
characters: ${characters},
filteredCharacters: ${filteredCharacters},
isLoading: ${isLoading},
isGridView: ${isGridView},
filterText: ${filterText}
    ''';
  }
}
