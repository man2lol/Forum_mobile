import 'package:flutter/material.dart';
import '../api/forum_api.dart';
import '../model/forum_model.dart';
import 'messages_screen.dart';

class SforumsScreen extends StatefulWidget {
  final int forumId;
  final String forumNom;

  const SforumsScreen({
    super.key,
    required this.forumId,
    required this.forumNom,
  });

  @override
  State<SforumsScreen> createState() => _SforumsScreenState();
}

class _SforumsScreenState extends State<SforumsScreen> {
  late Future<ForumModel> futureForum;

  @override
  void initState() {
    super.initState();
    futureForum = ForumApi().fetchForumById(widget.forumId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.forumNom),
      ),
      body: FutureBuilder<ForumModel>(
        future: futureForum,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.sforums.isEmpty) {
            return const Center(child: Text('Aucun sous-forum trouvé.'));
          }

          final sforums = snapshot.data!.sforums;

          return ListView.builder(
            itemCount: sforums.length,
            itemBuilder: (context, index) {
              final sforum = sforums[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MessagesScreen(
                          sforumId: sforum.id,
                          sforumNom: sforum.nom,
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      sforum.nom,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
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