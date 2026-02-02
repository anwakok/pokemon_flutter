import 'package:dio/dio.dart';
import '../core/dio_client.dart';
import '../models/pokemon.dart';
import '../models/pokemon_detail.dart';
import 'pokemon_repository.dart';

/// Repository Implementation ด้วย Dio
/// รองรับสูงสุด 100 Pokemon และ Favorites
class PokemonRepositoryImpl implements PokemonRepository {
  final Dio _dio = DioClient().client;

  // Favorites เก็บไว้ในหน่วยความจำ (ใช้ Shared Preferences จริงให้ใช้แปลง)
  final List<Pokemon> _favorites = [];

  @override
  Future<List<Pokemon>> getPokemonList({
    int limit = 150,
    int offset = 0,
  }) async {
    try {
      // จำกัดสูงสุด 150
      final actualLimit = limit > 150 ? 150 : limit;

      final response = await _dio.get(
        '/pokemon',
        queryParameters: {
          'limit': actualLimit,
          'offset': offset,
        },
      );

      final List<dynamic> results = response.data['results'];

      // สร้าง Pokemon objects และตรวจสอบ Favorites
      return results.map((json) {
        final pokemon = Pokemon.fromJson(json);
        pokemon.isFavorite = _favorites.any((fav) => fav.name == pokemon.name);
        return pokemon;
      }).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<PokemonDetail> getPokemonDetail(int id) async {
    try {
      final response = await _dio.get('/pokemon/$id');
      return PokemonDetail.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<Pokemon>> searchPokemon(String query) async {
    try {
      final response = await _dio.get('/pokemon/$query');
      final detail = PokemonDetail.fromJson(response.data);

      final pokemon = Pokemon(name: detail.name, url: '');
      pokemon.isFavorite = _favorites.any((fav) => fav.name == pokemon.name);

      return [pokemon];
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return [];
      }
      throw _handleError(e);
    }
  }

  @override
  void toggleFavorite(Pokemon pokemon) {
    final index = _favorites.indexWhere((fav) => fav.name == pokemon.name);

    if (index >= 0) {
      // ลบออก
      _favorites.removeAt(index);
      pokemon.isFavorite = false;
    } else {
      // เพิ่มเข้า
      _favorites.add(pokemon);
      pokemon.isFavorite = true;
    }
  }

  @override
  List<Pokemon> getFavorites() {
    return List.unmodifiable(_favorites);
  }

  @override
  bool isFavorite(String pokemonName) {
    return _favorites.any((fav) => fav.name == pokemonName);
  }

  Exception _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return Exception('⏱️ หมดเวลาเชื่อมต่อ');
      case DioExceptionType.receiveTimeout:
        return Exception('⏱️ หมดเวลารับข้อมูล');
      case DioExceptionType.badResponse:
        return Exception('❌ Error: ${e.response?.statusCode}');
      case DioExceptionType.connectionError:
        return Exception('📡 ไม่สามารถเชื่อมต่อได้');
      default:
        return Exception('❌ เกิดข้อผิดพลาด: ${e.message}');
    }
  }
}
