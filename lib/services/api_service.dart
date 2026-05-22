import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/house_model.dart';
import '../models/spell_model.dart';

class ApiService {
  static const String baseUrl = 'https://potterapi-fedeperin.vercel.app/en';

  Future<List<SpellModel>> fetchSpells() async {
    final response = await http.get(Uri.parse('$baseUrl/spells'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load spells: ${response.statusCode}');
    }

    final List<dynamic> jsonList = json.decode(response.body);
    return jsonList.map((json) => SpellModel.fromJson(json)).toList();
  }

  Future<List<HouseModel>> fetchHouses() async {
    final response = await http.get(Uri.parse('$baseUrl/houses'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load houses: ${response.statusCode}');
    }

    final List<dynamic> jsonList = json.decode(response.body);
    return jsonList.map((json) => HouseModel.fromJson(json)).toList();
  }
}
