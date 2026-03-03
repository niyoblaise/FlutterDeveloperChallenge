import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/favorite_country.dart';
import '../../repositories/favorites_repository.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesRepository _favoritesRepository;

  FavoritesCubit(this._favoritesRepository) : super(FavoritesInitial()) {
    _init();
  }

  void _init() {
    emit(FavoritesLoaded(_favoritesRepository.getFavorites()));
    _favoritesRepository.watchFavorites().listen((event) {
      emit(FavoritesLoaded(_favoritesRepository.getFavorites()));
    });
  }

  Future<void> toggleFavorite({
    required String cca2,
    required String name,
    required String flagUrl,
    required String capital,
  }) async {
    final country = FavoriteCountry(
      cca2: cca2,
      name: name,
      flagUrl: flagUrl,
      capital: capital,
    );
    await _favoritesRepository.toggleFavorite(country);
  }

  bool isFavorite(String cca2) {
    return _favoritesRepository.isFavorite(cca2);
  }
}
