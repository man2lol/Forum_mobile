import 'sforum_model.dart';

class ForumModel {
  final int id;
  final String nom;
  final DateTime dateCreation;
  final List<SforumModel> sforums;

  ForumModel({
    required this.id,
    required this.nom,
    required this.dateCreation,
    this.sforums = const [],
  });

  factory ForumModel.fromJson(Map<String, dynamic> json) {
    return ForumModel(
      id: json['id'] ?? 0,
      nom: json['nom'] ?? '',
      dateCreation: DateTime.parse(json['dateCreation']),
      sforums: (json['sforums'] as List<dynamic>?)
              ?.map((item) => SforumModel.fromJson(item))
              .toList() ??
          [],
    );
  }
}