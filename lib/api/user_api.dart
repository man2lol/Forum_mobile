import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../model/user.dart';

// Nom de la méthode permettant d’envoyer les données d’inscription à l’API
Future<int> registerUser(
  String firstName,
  String lastName,
  String email,
  String password,
) async {
  final String baseUrl = dotenv.env['API_BASE_URL']!;
  final uri = Uri.parse("$baseUrl/users");
  // API Platform demande pour le POST application/ld+json' pour le Content-Type et le Accept
  final headers = {
    'Content-Type': 'application/ld+json',
    'Accept': 'application/ld+json',
  };
  // Construction du corps de la requête avec les données d’inscription
  final body = json.encode({
    'prenom': firstName,
    'nom': lastName,
    'email': email,
    'password': password,
  });
  try {
    final response = await http.post(uri, headers: headers, body: body);
    if (response.statusCode == 201) {
      return 201;
    } else {
      print("Échec : ${response.statusCode}\nRéponse : ${response.body}");
      return response.statusCode;
    }
  } catch (e) {
    print("Exception lors de la requête : $e");
    return 0; // Erreur réseau
  }
}

Future<List<User>> fetchUsers() async {
  final String baseUrl = dotenv.env['API_BASE_URL']!;
  final uri = Uri.parse("$baseUrl/users");

  final response = await http.get(uri, headers: {'Accept': 'application/ld+json'});

  if (response.statusCode != 200) {
    throw Exception('Erreur HTTP ${response.statusCode} lors du chargement des utilisateurs');
  }

  final dynamic decoded = json.decode(response.body);
  List<dynamic> members = [];

  if (decoded is Map<String, dynamic>) {
    members = (decoded['hydra:member'] ?? decoded['member'] ?? []) as List<dynamic>;
  } else if (decoded is List<dynamic>) {
    members = decoded;
  }

  return members
      .whereType<Map<String, dynamic>>()
      .map(User.fromJson)
      .toList();
}
Future<http.Response> login(String email, String password) async {
  final String baseUrl = dotenv.env['API_BASE_URL']!;
  final url = Uri.parse("$baseUrl/authentification_token");
  final headers = {
    'accept': 'application/json',
    'Content-Type': 'application/json',
  };
  final body = jsonEncode({
    'email': email,
    'password': password,
  });
  final response = await http.post(
    url,
    headers: headers,
    body: body,
  );

  if (response.statusCode == 200) {
    return response;
  } else {
    throw Exception('Failed to login: ${response.reasonPhrase}');
  }
}