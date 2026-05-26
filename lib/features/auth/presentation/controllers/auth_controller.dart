import 'package:flutter/foundation.dart';

import '../../../../core/errors/auth_failure.dart';
import '../../domain/usecases/sign_in_with_email.dart';
import '../../domain/usecases/sign_in_with_google.dart';
import '../../domain/usecases/sign_out.dart';
import '../../domain/usecases/sign_up_with_email.dart';

class AuthController extends ChangeNotifier {
  final SignInWithEmail signInWithEmail;
  final SignInWithGoogle signInWithGoogle;
  final SignUpWithEmail signUpWithEmail;
  final SignOut signOut;

  AuthController({
    required this.signInWithEmail,
    required this.signInWithGoogle,
    required this.signUpWithEmail,
    required this.signOut,
  });

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    return _runAuthAction(() {
      return signInWithEmail(
        email: email.trim(),
        password: password,
      );
    });
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    return _runAuthAction(() {
      return signUpWithEmail(
        name: name.trim(),
        email: email.trim(),
        password: password,
      );
    });
  }

  Future<bool> loginWithGoogle() async {
    return _runAuthAction(() => signInWithGoogle());
  }

  Future<void> logout() => signOut();

  Future<bool> _runAuthAction(Future<void> Function() action) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      await action();
      _setLoading(false);
      return true;
    } on AuthFailure catch (error) {
      _errorMessage = error.message;
    } catch (_) {
      _errorMessage = 'Da co loi xay ra. Vui long thu lai.';
    }

    _setLoading(false);
    return false;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
