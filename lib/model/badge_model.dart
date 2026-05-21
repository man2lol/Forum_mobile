class BadgeModel {
  final int id;
  final String nom;
  final String description;

  BadgeModel({
    required this.id,
    required this.nom,
    required this.description,
  });

  factory BadgeModel.fromJson(Map<String, dynamic> json) {
    return BadgeModel(
      id: json['id'] ?? 0,
      nom: json['nom'] ?? '',
      description: json['description'] ?? '',
    );
  }
}