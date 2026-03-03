import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/injection.dart';
import '../../logic/home/home_cubit.dart';
import '../../logic/home/home_state.dart';
import '../../logic/favorites/favorites_cubit.dart';
import '../../logic/favorites/favorites_state.dart';
import '../widgets/country_list_item.dart';
import '../widgets/shimmer_loader.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeCubit>()..fetchCountries(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Countries'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  return TextFormField(
                    onChanged: (value) =>
                        context.read<HomeCubit>().filterCountries(value),
                    decoration: const InputDecoration(
                      hintText: 'Search for a country',
                      prefixIcon: Icon(Icons.search),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  if (state is HomeLoading) {
                    return const ShimmerLoader();
                  } else if (state is HomeLoaded) {
                    if (state.filteredCountries.isEmpty) {
                      return const Center(
                        child: Text('No countries found.'),
                      );
                    }
                    return BlocBuilder<FavoritesCubit, FavoritesState>(
                      builder: (context, favoritesState) {
                        return ListView.separated(
                          itemCount: state.filteredCountries.length,
                          separatorBuilder: (context, index) => const Divider(
                            height: 1,
                            indent: 16,
                            endIndent: 16,
                          ),
                          itemBuilder: (context, index) {
                            final country = state.filteredCountries[index];
                            final isFavorite = context
                                .read<FavoritesCubit>()
                                .isFavorite(country.cca2);
                            return CountryListItem(
                              country: country,
                              isFavorite: isFavorite,
                              onToggleFavorite: () {
                                context.read<FavoritesCubit>().toggleFavorite(
                                      cca2: country.cca2,
                                      name: country.name,
                                      flagUrl: country.flagUrl,
                                      capital: country.capital,
                                    );
                              },
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailScreen(
                                      cca2: country.cca2,
                                      name: country.name,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    );
                  } else if (state is HomeError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(state.message),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () =>
                                context.read<HomeCubit>().fetchCountries(),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
