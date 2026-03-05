import 'package:flutter/foundation.dart';
import 'package:spotify_clone/data/repository/auth/auth_repository_firebase.dart';
import 'package:spotify_clone/util/command.dart';
import 'package:spotify_clone/util/result.dart';

class SignupViewmodel extends ChangeNotifier {
  final AuthRepositoryFirebase _authRepositoryFirebase;

  SignupViewmodel({required AuthRepositoryFirebase authRepositoryFirebase})
    : _authRepositoryFirebase = authRepositoryFirebase {
    signup = Command1<void, (String email, String password)>(_signup);
  }

  bool isLoading = false;
  String? error;
  late Command1 signup;

  String? _email;

  // void updateRepository(AuthRepository repository) {
  //   _repository = repository;
  // }

  void setEmail(String email) {
    _email = email;
  }

  Future<Result<void>> _signup((String, String) credentials) async {
    final (email, password) = credentials;

    return await _authRepositoryFirebase.signup(
      email: email,
      password: password,
    );
  }

  // Future<Result<void>> _signup((String, String) credentials) async {
  //   final (email, password) = credentials;
  //   final result = await _authRepositoryFirebase.signup(
  //     email: email,
  //     password: password,
  //   );
  //   if (result is Error<void>) {
  //     // _log.warning('Login failed! ${result.error}');
  //     result.error;
  //   }
  //   return result;
  // }

  // Future<bool> signup(String password) async {
  //   if (_email == null || _email!.isEmpty) {
  //     error = "Email not set";
  //     notifyListeners();
  //     return false;
  //   }
  //
  //   isLoading = true;
  //   error = null;
  //   notifyListeners();
  //
  //   final result = await _repository.signup(email: _email!, password: password);
  //
  //   isLoading = false;
  //
  //   bool success = false;
  //
  //   result.when(
  //     ok: (_) {
  //       success = true;
  //     },
  //     error: (e) {
  //       error = e.toString();
  //       success = false;
  //     },
  //   );
  //
  //   notifyListeners();
  //   return success;
  // }

  // void reset() {
  //   _email = null;
  //   error = null;
  //   isLoading = false;
  //   notifyListeners();
  // }
}
