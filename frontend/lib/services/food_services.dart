import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:frontend/config/app_config.dart';
import 'package:frontend/models/food_model.dart';

class FoodService {

  Future<List<Food>> getAllFoods() async {
    final response = await http.get(Uri.parse('$baseUrl/foods'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((e) => Food.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load foods');
    }
  }
}

