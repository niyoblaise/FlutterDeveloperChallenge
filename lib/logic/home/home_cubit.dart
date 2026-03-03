import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'home_state.dart';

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
      emit(HomeError(e.toString()));
    }
  }

  void filterCountries(String query) {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      if (query.isEmpty) {
        emit(currentState.copyWith(
          filteredCountries: currentState.countries,
          searchQuery: '',
        ));
      } else {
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
}
