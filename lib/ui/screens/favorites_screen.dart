import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/favorites/favorites_cubit.dart';
import '../../logic/favorites/favorites_state.dart';
import '../../logic/theme/theme_cubit.dart';
import '../widgets/country_list_item.dart';
import '../../models/country_summary.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        actions: [
          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return IconButton(
                icon: Icon(
                  themeMode == ThemeMode.light
                      ? Icons.dark_mode
                      : Icons.light_mode,
                ),
                onPressed: () => context.read<ThemeCubit>().toggleTheme(),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesLoaded) {
            if (state.favorites.isEmpty) {
              return const Center(
                child: Text('No countries have been favorited.'),
              );
            }
            return ListView.separated(
              itemCount: state.favorites.length,
              separatorBuilder: (context, index) => const Divider(
                height: 1,
                indent: 16,
                endIndent: 16,
              ),
              itemBuilder: (context, index) {
                final favorite = state.favorites[index];
                // Map FavoriteCountry to CountrySummary for CountryListItem
                final countrySummary = CountrySummary(
                  cca2: favorite.cca2,
                  name: favorite.name,
                  flagUrl: favorite.flagUrl,
                  population: 0, // Not stored in favorite model
                  capital: favorite.capital,
                );

                return CountryListItem(
                  country: countrySummary,
                  isFavorite: true,
                  subtitle: 'Capital: ${favorite.capital}',
                  onToggleFavorite: () {
                    context.read<FavoritesCubit>().toggleFavorite(
                          cca2: favorite.cca2,
                          name: favorite.name,
                          flagUrl: favorite.flagUrl,
                          capital: favorite.capital,
                        );
                  },
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(
                          cca2: favorite.cca2,
                          name: favorite.name,
                        ),
                      ),
                    );
                  },
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
