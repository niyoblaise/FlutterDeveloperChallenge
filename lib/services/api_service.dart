import 'package:dio/dio.dart';
import '../models/country_summary.dart';
import '../models/country_details.dart';

class ApiService {
  final Dio _dio;
  static const String _baseUrl = 'https://restcountries.com/v3.1';

  ApiService(this._dio);

  Future<List<CountrySummary>> getAllCountries() async {
    try {
      final response = await _dio.get(
        '$_baseUrl/all',
        queryParameters: {
          'fields': 'name,flags,population,cca2,capital',
        },
      );
      if (response.data is List) {
        return (response.data as List)
            .map((json) => CountrySummary.fromJson(json))
            .toList();
      }
      return [];
    } catch (e) {
      rethrow;
    }
  }

  Future<CountryDetails> getCountryDetails(String code) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/alpha/$code',
        queryParameters: {
          'fields': 'name,flags,population,capital,region,subregion,area,timezones',
        },
      );
      return CountryDetails.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<CountrySummary>> searchCountries(String name) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/name/$name',
        queryParameters: {
          'fields': 'name,flags,population,cca2,capital',
        },
      );
      if (response.data is List) {
        return (response.data as List)
            .map((json) => CountrySummary.fromJson(json))
            .toList();
      }
      return [];
    } catch (e) {
      if (e is DioException && e.response?.statusCode == 404) {
        return [];
      }
      rethrow;
    }
  }
}
