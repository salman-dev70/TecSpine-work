import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tecspine_1st_work/repositpry/auth_repo.dart';
import 'package:riverpod/legacy.dart';
import 'package:tecspine_1st_work/services/user_service.dart';

final userServiceProvider = Provider.autoDispose<UserService>((ref) {
  return UserService();
});

final authRepoProvider = Provider.autoDispose<AuthRepo>((ref) {
  return AuthRepo(ref.read(userServiceProvider));
});
