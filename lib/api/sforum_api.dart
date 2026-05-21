import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../model/sforum_model.dart';

class SforumApi {
  final String baseUrl = dotenv.env['API_BASE_URL']!;

  Future<SforumModel> fetchSforumById(int id) async {
    final url = "$baseUrl/sforums/$id";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      print(data);
      return SforumModel.fromJson(data);
    } else {
      throw Exception('Erreur HTTP ${response.statusCode}');
    }
  }
}