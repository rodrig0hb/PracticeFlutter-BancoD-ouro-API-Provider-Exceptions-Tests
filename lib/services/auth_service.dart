import '../dao/user_dao.dart';

class AuthService {
  final UserDao _dao = UserDao();

  bool login(String email, String password) {
    final user = _dao.findUser(email, password);
    return user != null;
  }
}
