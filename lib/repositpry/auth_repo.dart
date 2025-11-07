import 'package:tecspine_1st_work/model/user_model.dart';
import 'package:tecspine_1st_work/services/user_service.dart';

class AuthRepo {
  final UserService userService;

  AuthRepo(this.userService);

  Future<void> saveUser({
    required String userName,
    required String email,
    required String password,
  }) async {
    try {
      final user = User(name: userName, email: email, password: password);
      userService.saveUser(user);
    } catch (e) {
      print(e);
    }
  }

  Future<User?> getUser() => userService.getUser();

  Future<void> clearUser() => userService.clearUser();
}
