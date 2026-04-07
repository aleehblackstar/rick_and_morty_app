import 'package:dio/dio.dart';
import 'package:rick_and_morty_app/models/character.model.dart';

class CharacterRepository {
  final _dio = Dio(BaseOptions(baseUrl: "https://rickandmortyapi.com/api/"));

  // Busca uma página de personagens
  // page=1 traz os primeiros 20, page=2 os próximos 20, etc.
  Future<List<CharacterModel>> getCharacters({int page = 1}) async {
    final response = await _dio.get(
      "character",
      queryParameters: {"page": page},
    );

    // a API retorna { "info": {...}, "results": [...] }
    // então acessamos 'results' para pegar a lista
    final list = response.data['results'] as List;

    // converte cada item do JSON em um CharacterModel
    return list.map((item) => CharacterModel.fromMap(item)).toList();
  }

  // Busca personagens filtrando por nome
  Future<List<CharacterModel>> searchCharacters({
    required String query,
    int page = 1,
  }) async {
    final response = await _dio.get(
      "character",
      queryParameters: {
        "page": page,
        "name": query, // a API aceita filtro por nome direto na URL
      },
    );

    final list = response.data['results'] as List;
    return list.map((item) => CharacterModel.fromMap(item)).toList();
  }
}
