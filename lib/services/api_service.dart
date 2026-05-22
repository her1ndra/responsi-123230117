import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/spell_model.dart';
import '../models/house_model.dart';

class ApiService {
  static const String _baseUrl = 'https://potterapi-fedeperin.vercel.app/en';

  Future<List<SpellModel>> getSpells() async {
    final response = await http.get(Uri.parse('$_baseUrl/spells'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((e) => SpellModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load spells');
  }

  Future<List<HouseModel>> getHouses() async {
    final response = await http.get(Uri.parse('$_baseUrl/houses'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((e) => HouseModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load houses');
  }
}
