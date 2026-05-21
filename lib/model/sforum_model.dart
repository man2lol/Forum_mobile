import 'message_model.dart';

/************************************** */
class SforumModel {
  final int id;
  final String nom;
  final DateTime? dateCreation;
  final List<MessageModel> messages;

  SforumModel({
    required this.id,
    required this.nom,
    this.dateCreation,
    this.messages = const [],
  });

  factory SforumModel.fromJson(Map<String, dynamic> json) {
    return SforumModel(
      id: json['id'] ?? 0,
      nom: json['nom'] ?? '',
      dateCreation: json['dateCreation'] != null
          ? DateTime.parse(json['dateCreation'])
          : null,
      messages: (json['messages'] as List<dynamic>?)
              ?.map((item) => MessageModel.fromJson(item))
              .toList() ??
          [],
    );
  }
}
