import 'package:flutter/material.dart';
import '../api/sforum_api.dart';
import '../model/sforum_model.dart';

class MessagesScreen extends StatefulWidget {
  final int sforumId;
  final String sforumNom;

  const MessagesScreen({
    super.key,
    required this.sforumId,
    required this.sforumNom,
  });

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  late Future<SforumModel> futureSforum;

  @override
  void initState() {
    super.initState();
    futureSforum = SforumApi().fetchSforumById(widget.sforumId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.sforumNom),
      ),
      body: FutureBuilder<SforumModel>(
        future: futureSforum,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.messages.isEmpty) {
            return const Center(child: Text('Aucun message trouvé.'));
          }

          final messages = snapshot.data!.messages;

          return ListView.builder(
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final m = messages[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                color: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${m.postedAt.day.toString().padLeft(2, '0')}/"
                        "${m.postedAt.month.toString().padLeft(2, '0')}/"
                        "${m.postedAt.year} à "
                        "${m.postedAt.hour.toString().padLeft(2, '0')}:"
                        "${m.postedAt.minute.toString().padLeft(2, '0')}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        m.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        m.content,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[800],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "${m.userFirstName} ${m.userLastName}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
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