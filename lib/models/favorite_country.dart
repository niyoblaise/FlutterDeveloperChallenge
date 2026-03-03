import 'package:hive/hive.dart';

part 'favorite_country.g.dart';

@HiveType(typeId: 0)
class FavoriteCountry extends HiveObject {
  @HiveField(0)
  final String cca2;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String flagUrl;

  @HiveField(3)
  final String capital;

  FavoriteCountry({
    required this.cca2,
    required this.name,
    required this.flagUrl,
    required this.capital,
  });
}
