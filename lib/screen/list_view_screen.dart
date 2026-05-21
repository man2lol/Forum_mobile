import 'package:flutter/material.dart';
import '../model/user.dart';
import '../controller/user_controller.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen> {
  final UserController _userController = UserController();
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await _userController.loadUsers();
    } catch (e) {
      _errorMessage = e.toString();
    }

    if (!mounted) return;
    setState(() {
      _isLoading = false;
    });
  }

  void _showAddUserDialog() {
    final TextEditingController prenomController = TextEditingController();
    final TextEditingController nomController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Ajouter un utilisateur'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: prenomController,
                decoration: const InputDecoration(
                  labelText: 'Prénom',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                if (prenomController.text.isNotEmpty &&
                    nomController.text.isNotEmpty) {
                  setState(() {
                    _userController.addUser(
                      nomController.text,
                      prenomController.text,
                    );
                  });

                  Navigator.pop(context);

                  ScaffoldMessenger.of(this.context).showSnackBar(
                    const SnackBar(
                      content: Text('Utilisateur ajouté'),
                    ),
                  );
                }
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildUserList() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Impossible de charger les utilisateurs.'),
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _loadUsers,
                child: const Text('Reessayer'),
              ),
            ],
          ),
        ),
      );
    }

    if (_userController.users.isEmpty) {
      return const Center(child: Text('Aucun utilisateur trouve.'));
    }

    return ListView.builder(
      itemCount: _userController.users.length,
      itemBuilder: (BuildContext context, int index) {
        User user = _userController.users[index];

        return Dismissible(
          key: Key(user.id),
          direction: DismissDirection.startToEnd,
          onDismissed: (direction) {
            setState(() {
              _userController.removeUserAt(index);
            });
          },
          background: Container(
            color: Colors.indigo,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.person, color: Colors.indigo),
              title: Text(
                '${user.prenom} ${user.nom}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('Utilisateur enregistré'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(user: user),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Liste d\'utilisateurs',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: _buildUserList(),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddUserDialog,
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add),
      ),
    );
  }
}