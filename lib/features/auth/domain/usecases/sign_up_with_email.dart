import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

class SignUpWithEmail {
  final AuthRepository repository;

  const SignUpWithEmail(this.repository);

  Future<AppUser> call({
    required String name,
    required String email,
    required String password,
  }) {
    return repository.signUpWithEmail(
      name: name,
      email: email,
      password: password,
    );
  }
}
