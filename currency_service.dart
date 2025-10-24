import 'dart:convert';
import 'package:http/http.dart' as http;
import 'currency_model.dart';

class CurrencyService {
  static const String baseUrl = 'https://cbu.uz/ru/arkhiv-kursov-valyut/json';

  static Future<List<CurrencyRate>> getAllCurrencies({String? date}) async {
    String url = baseUrl;
    if (date != null && date.isNotEmpty) {
      url += '/all/$date/';
    } else {
      url += '/';
    }

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((item) => CurrencyRate.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load currency rates: ${response.statusCode}');
    }
  }

  static Future<CurrencyRate> getCurrencyByCode(String code, {String? date}) async {
    String url = baseUrl;
    if (date != null && date.isNotEmpty) {
      url += '/$code/$date/';
    } else {
      url += '/$code/';
    }

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final dynamic jsonData = json.decode(response.body);
      if (jsonData is List && jsonData.isNotEmpty) {
        return CurrencyRate.fromJson(jsonData[0]);
      } else if (jsonData is Map<String, dynamic>) {
        return CurrencyRate.fromJson(jsonData);
      } else {
        throw Exception('Unexpected response format');
      }
    } else {
      throw Exception('Failed to load currency rate: ${response.statusCode}');
    }
  }
}