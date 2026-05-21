import 'package:flutter/material.dart';
import '../model/user.dart';

class DetailScreen extends StatelessWidget {
  final User user;

  const DetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${user.prenom} ${user.nom}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.phone, color: Colors.indigo),
                  title: const Text('Téléphone'),
                  subtitle: Text(user.telephone),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.home, color: Colors.indigo),
                  title: const Text('Adresse'),
                  subtitle: Text(user.rue),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.location_city, color: Colors.indigo),
                  title: const Text('Ville'),
                  subtitle: Text('${user.ville} (${user.codePostal})'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}