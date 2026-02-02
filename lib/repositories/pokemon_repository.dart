import '../models/pokemon.dart';
import '../models/pokemon_detail.dart';

/// Abstract Repository Interface
/// ทำให้ง่ายต่อการทดสอบและเปลี่ยน implementation
abstract class PokemonRepository {
  /// ดึงรายการ Pokemon (รองรับสูงสุด 150 ตัว)
  Future<List<Pokemon>> getPokemonList({
    int limit = 150,
    int offset = 0,
  });

  /// ดึงข้อมูลละเอียดของ Pokemon
  Future<PokemonDetail> getPokemonDetail(int id);

  /// ค้นหา Pokemon ด้วยชื่อ
  Future<List<Pokemon>> searchPokemon(String query);

  /// เพิ่ม/ลบ Pokemon จาก Favorites
  void toggleFavorite(Pokemon pokemon);

  /// ดึง Favorites
  List<Pokemon> getFavorites();

  /// ตรวจสอบว่า Pokemon เป็น Favorite หรือไม่
  bool isFavorite(String pokemonName);
}
