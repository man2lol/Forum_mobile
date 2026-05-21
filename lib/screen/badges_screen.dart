import 'package:flutter/material.dart';
import '../api/badge_api.dart';
import '../model/badge_model.dart';

class BadgesScreen extends StatefulWidget {
  const BadgesScreen({super.key});

  @override
  State<BadgesScreen> createState() => _BadgesScreenState();
}

class _BadgesScreenState extends State<BadgesScreen> {
  late Future<List<BadgeModel>> futureBadges;

  @override
  void initState() {
    super.initState();
    // Appel de l'API pour récupérer la liste des badges
    futureBadges = BadgeApi().fetchBadges();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Badges'),
      ),
      body: FutureBuilder<List<BadgeModel>>(
        future: futureBadges,
        builder: (context, snapshot) {
          // Chargement en cours
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Erreur
          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }

          // Aucun badge
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucun badge trouvé.'));
          }

          final badges = snapshot.data!;

          return ListView.builder(
            itemCount: badges.length,
            itemBuilder: (context, index) {
              final badge = badges[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nom du badge en gras
                      Text(
                        badge.nom,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Description du badge
                      Text(badge.description),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}