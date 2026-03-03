import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'home_state.dart';
import '../../core/error_handler.dart';

class HomeCubit extends Cubit<HomeState> {
  final ApiService _apiService;

  HomeCubit(this._apiService) : super(HomeInitial());

  Future<void> fetchCountries() async {
    emit(HomeLoading());
    try {
      final countries = await _apiService.getAllCountries();
      emit(HomeLoaded(
        countries: countries,
        filteredCountries: countries,
      ));
    } catch (e) {
      emit(HomeError(ErrorHandler.getMessage(e)));
    }
  }

  void filterCountries(String query) {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      final filtered = currentState.countries
          .where((country) =>
              country.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
      emit(currentState.copyWith(
        filteredCountries: filtered,
        searchQuery: query,
      ));
    }
  }
}
