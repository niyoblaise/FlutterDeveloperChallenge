import 'package:equatable/equatable.dart';

class CountrySummary extends Equatable {
  final String name;
  final String flagUrl;
  final int population;
  final String cca2;
  final String capital;

  const CountrySummary({
    required this.name,
    required this.flagUrl,
    required this.population,
    required this.cca2,
    required this.capital,
  });

  factory CountrySummary.fromJson(Map<String, dynamic> json) {
    final capitals = json['capital'] as List<dynamic>?;
    return CountrySummary(
      name: json['name']['common'] ?? '',
      flagUrl: json['flags']['png'] ?? json['flags']['svg'] ?? '',
      population: json['population'] ?? 0,
      cca2: json['cca2'] ?? '',
      capital: (capitals != null && capitals.isNotEmpty)
          ? capitals[0].toString()
          : 'N/A',
    );
  }

  @override
  List<Object?> get props => [name, flagUrl, population, cca2, capital];
}
