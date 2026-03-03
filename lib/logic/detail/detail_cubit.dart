import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'detail_state.dart';
import '../../core/error_handler.dart';

class DetailCubit extends Cubit<DetailState> {
  final ApiService _apiService;

  DetailCubit(this._apiService) : super(DetailInitial());

  Future<void> fetchCountryDetails(String code) async {
    emit(DetailLoading());
    try {
      final country = await _apiService.getCountryDetails(code);
      emit(DetailLoaded(country));
    } catch (e) {
      emit(DetailError(ErrorHandler.getMessage(e)));
    }
  }
}
