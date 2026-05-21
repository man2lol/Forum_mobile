import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../model/forum_model.dart';

class ForumApi {
  final String baseUrl = dotenv.env['API_BASE_URL']!;

  Future<List<ForumModel>> fetchForums() async {
    final url = "$baseUrl/forums";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> members = data['member'] ?? [];
      return members.map((item) => ForumModel.fromJson(item)).toList();
    } else {
      throw Exception('Erreur HTTP ${response.statusCode}');
    }
  }

  Future<ForumModel> fetchForumById(int id) async {
    final url = "$baseUrl/forums/$id";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      //print(data);
      return ForumModel.fromJson(data);
    } else {
      throw Exception('Erreur HTTP ${response.statusCode}');
    }
  }
}