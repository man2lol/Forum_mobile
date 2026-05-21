import '../model/user.dart';
import '../api/user_api.dart';

class UserController {
  final List<User> _users = [];

  List<User> get users => _users;

  Future<void> loadUsers() async {
    final loadedUsers = await fetchUsers();

    _users
      ..clear()
      ..addAll(loadedUsers);
    sortByPrenom();
  }

  void addUser(String nom, String prenom) {
    _users.add(User(nom, prenom));
    sortByPrenom();
  }

  void sortByPrenom() {
    _users.sort((a, b) => a.prenom.compareTo(b.prenom));
  }

  void removeUserAt(int index) {
    _users.removeAt(index);
  }
}