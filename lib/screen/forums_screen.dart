import 'package:flutter/material.dart';
import '../api/forum_api.dart';
import '../model/forum_model.dart';
import 'sforums_screen.dart';

class ForumsScreen extends StatefulWidget {
  const ForumsScreen({super.key});

  @override
  State<ForumsScreen> createState() => _ForumsScreenState();
}

class _ForumsScreenState extends State<ForumsScreen> {
  late Future<List<ForumModel>> futureForums;

  @override
  void initState() {
    super.initState();
    futureForums = ForumApi().fetchForums();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forums'),
      ),
      body: FutureBuilder<List<ForumModel>>(
        future: futureForums,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucun forum trouvé.'));
          }

          final forums = snapshot.data!;

          return ListView.builder(
            itemCount: forums.length,
            itemBuilder: (context, index) {
              final forum = forums[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SforumsScreen(
                          forumId: forum.id,
                          forumNom: forum.nom,
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          forum.nom,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "${forum.dateCreation.day.toString().padLeft(2, '0')}/"
                          "${forum.dateCreation.month.toString().padLeft(2, '0')}/"
                          "${forum.dateCreation.year} à "
                          "${forum.dateCreation.hour.toString().padLeft(2, '0')}:"
                          "${forum.dateCreation.minute.toString().padLeft(2, '0')}",
                        ),
                      ],
                    ),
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