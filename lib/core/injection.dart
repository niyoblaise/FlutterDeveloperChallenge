import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import '../services/api_service.dart';
import '../repositories/favorites_repository.dart';
import '../logic/home/home_cubit.dart';
import '../logic/detail/detail_cubit.dart';
import '../logic/favorites/favorites_cubit.dart';
import '../logic/theme/theme_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Services
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => ApiService(sl()));

  // Repositories
  final favoritesRepository = FavoritesRepository();
  await favoritesRepository.init();
  sl.registerLazySingleton(() => favoritesRepository);

  // Cubits
  sl.registerFactory(() => HomeCubit(sl()));
  sl.registerFactory(() => DetailCubit(sl()));
  sl.registerFactory(() => FavoritesCubit(sl()));
  sl.registerLazySingleton(() => ThemeCubit());
}
