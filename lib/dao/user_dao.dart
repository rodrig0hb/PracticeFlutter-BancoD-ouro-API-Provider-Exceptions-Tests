import '../models/user.dart';

class UserDao {
  final List<User> _users = [
    User(email: 'admin@email.com', password: '123'),
  ];

  User? findUser(String email, String password) {
    try {
      return _users.firstWhere(
        (u) => u.email == email && u.password == password,
      );
    } catch (e) {
      return null;
    }
  }
}
