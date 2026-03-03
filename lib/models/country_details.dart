import 'package:equatable/equatable.dart';

class CountryDetails extends Equatable {
  final String name;
  final String flagUrl;
  final int population;
  final String capital;
  final String region;
  final String subregion;
  final double area;
  final List<String> timezones;

  const CountryDetails({
    required this.name,
    required this.flagUrl,
    required this.population,
    required this.capital,
    required this.region,
    required this.subregion,
    required this.area,
    required this.timezones,
  });

  factory CountryDetails.fromJson(Map<String, dynamic> json) {
    final capitals = json['capital'] as List<dynamic>?;
    return CountryDetails(
      name: json['name']['common'] ?? '',
      flagUrl: json['flags']['png'] ?? json['flags']['svg'] ?? '',
      population: json['population'] ?? 0,
      capital: (capitals != null && capitals.isNotEmpty) ? capitals[0].toString() : 'N/A',
      region: json['region'] ?? '',
      subregion: json['subregion'] ?? '',
      area: (json['area'] as num?)?.toDouble() ?? 0.0,
      timezones: (json['timezones'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
    );
  }

  @override
  List<Object?> get props => [
        name,
        flagUrl,
        population,
        capital,
        region,
        subregion,
        area,
        timezones,
      ];
}
