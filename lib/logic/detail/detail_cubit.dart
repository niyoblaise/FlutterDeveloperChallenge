import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'detail_state.dart';

class DetailCubit extends Cubit<DetailState> {
  final ApiService _apiService;

  DetailCubit(this._apiService) : super(DetailInitial());

  Future<void> fetchCountryDetails(String cca2) async {
    emit(DetailLoading());
    try {
      final country = await _apiService.getCountryDetails(cca2);
      emit(DetailLoaded(country));
    } catch (e) {
      emit(DetailError(e.toString()));
    }
  }
}
