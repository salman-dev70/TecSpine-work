import 'package:riverpod/legacy.dart';
import 'package:tecspine_1st_work/model/user_model.dart';
import 'package:tecspine_1st_work/providers/provider.dart';
import 'package:tecspine_1st_work/repositpry/auth_repo.dart';

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.read(authRepoProvider));
});

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._authRepo) : super(InitialState());

  final AuthRepo _authRepo;

  // User Signup

  Future<void> signUpUser({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      state = LoadingState();

      await _authRepo.saveUser(
        userName: username,
        email: email,
        password: password,
      );
      state = LoadingSuccessfulState();
    } catch (e) {
      state = ErrorState(message: e.toString());
    }
  }
  // User Login

  Future<void> loginUser() async {
    try {
      state = LoadingState();
      await _authRepo.getUser();
      state = LoadingSuccessfulState();
    } catch (e) {
      state = ErrorState(message: e.toString());
    }
  }

  // User Logout

  Future<void> userLogout() async {
    try {
      state = LoadingState();
      _authRepo.clearUser();
      state = LoadingSuccessfulState();
    } catch (e) {
      state = ErrorState(message: e.toString());
    }
  }
}

sealed class AuthState {
  const AuthState();
}

class InitialState extends AuthState {}

class LoadingState extends AuthState {}

class LoadingSuccessfulState extends AuthState {
  get username => null;
}

class ErrorState extends AuthState {
  final String message;
  const ErrorState({required this.message});
}
