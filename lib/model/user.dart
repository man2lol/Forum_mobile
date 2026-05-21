import 'package:uuid/uuid.dart';

class User {
  static final Uuid _uuid = Uuid();

  final String id;
  String _nom;
  String _prenom;
  String telephone;
  String rue;
  String ville;
  String codePostal;

  User(
    this._nom,
    this._prenom, {
    String? id,
    this.telephone = '0123456789',
    this.rue = '12 rue de Paris',
    this.ville = 'Lyon',
    this.codePostal = '69000',
  }) : id = id ?? _uuid.v4();

  String get nom => _nom;
  String get prenom => _prenom;

  set nom(String value) {
    if (value.isNotEmpty) {
      _nom = value;
    }
  }

  set prenom(String value) {
    if (value.isNotEmpty) {
      _prenom = value;
    }
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      (json['nom'] ?? '').toString(),
      (json['prenom'] ?? '').toString(),
      id: (json['id'] ?? json['@id'] ?? '').toString().isEmpty
          ? null
          : (json['id'] ?? json['@id']).toString(),
      telephone: (json['telephone'] ?? 'Non renseigne').toString(),
      rue: (json['rue'] ?? 'Non renseignee').toString(),
      ville: (json['ville'] ?? 'Non renseignee').toString(),
      codePostal: (json['codePostal'] ?? '').toString(),
    );
  }
}