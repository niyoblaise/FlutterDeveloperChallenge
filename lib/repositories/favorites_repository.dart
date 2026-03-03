import 'package:hive_flutter/hive_flutter.dart';
import '../models/favorite_country.dart';

class FavoritesRepository {
  static const String _boxName = 'favorites';

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(FavoriteCountryAdapter());
    await Hive.openBox<FavoriteCountry>(_boxName);
  }

  Box<FavoriteCountry> get _box => Hive.box<FavoriteCountry>(_boxName);

  List<FavoriteCountry> getFavorites() {
    return _box.values.toList();
  }

  Future<void> toggleFavorite(FavoriteCountry country) async {
    if (_box.containsKey(country.cca2)) {
      await _box.delete(country.cca2);
    } else {
      await _box.put(country.cca2, country);
    }
  }

  bool isFavorite(String cca2) {
    return _box.containsKey(cca2);
  }

  Stream<BoxEvent> watchFavorites() {
    return _box.watch();
  }
}
