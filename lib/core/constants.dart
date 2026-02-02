/// ค่าคงที่ของแอปพลิเคชัน
class AppConstants {
  // API
  static const String baseUrl = 'https://pokeapi.co/api/v2';
  static const int apiTimeout = 10;

  // Pagination
  static const int defaultLimit = 20;
  static const int defaultOffset = 0;

  // Images
  static const String pokemonImageUrl =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork';
}

/// สีของ Pokemon Types
class PokemonTypeColors {
  static const Map<String, int> colors = {
    'fire': 0xFFE84B3F,
    'water': 0xFF479EFD,
    'grass': 0xFF63BC5A,
    'electric': 0xFFF8D030,
    'psychic': 0xFFEE99AC,
    'ice': 0xFF78D7D7,
    'dragon': 0xFF7E56E3,
    'dark': 0xFF6F5849,
    'fairy': 0xFFEE99AC,
    'fighting': 0xFFC1191E,
    'flying': 0xFFA98FF3,
    'poison': 0xFFA33EA1,
    'ground': 0xFFDEAD54,
    'rock': 0xFFA29601,
    'bug': 0xFFA8B820,
    'ghost': 0xFF705898,
    'steel': 0xFF9EB9D0,
    'normal': 0xFFA8A878,
  };

  static int getColorByType(String type) {
    return colors[type.toLowerCase()] ?? 0xFFA8A878;
  }
}
