import 'package:flutter/foundation.dart';
import 'package:spotify_clone/data/repository/auth/auth_repository_firebase.dart';
import 'package:spotify_clone/util/command.dart';
import 'package:spotify_clone/util/result.dart';

class LoginViewmodel extends ChangeNotifier {
  final AuthRepositoryFirebase _authRepositoryFirebase;

  LoginViewmodel({required AuthRepositoryFirebase authRepositoryFirebase})
    : _authRepositoryFirebase = authRepositoryFirebase {
    login = Command1<void, (String email, String password)>(_login);
  }

  bool isLoading = false;
  String? error;
  late Command1 login;

  // void updateRepository(AuthRepositoryFirebase authRepositoryFirebase) {
  //   _authRepositoryFirebase = authRepositoryFirebase;
  // }

  Future<Result<void>> _login((String, String) credentials) async {
    final (email, password) = credentials;
    final result = await _authRepositoryFirebase.login(
      email: email,
      password: password,
    );
    if (result is Error<void>) {
      // _log.warning('Login failed! ${result.error}');
      result.error;
    }
    return result;
  }

  // @override
  // Future<Result<void>> _login({
  //   required String email,
  //   required String password,
  // }) async {
  //   try {
  //     return await _authRepositoryFirebase.login(
  //       email: email,
  //       password: password,
  //     );
  //   } catch (e) {
  //     return Result.error(e is Exception ? e : Exception(e.toString()));
  //   }
  // }
}
