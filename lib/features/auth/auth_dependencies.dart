import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'data/datasources/firebase_auth_remote_data_source.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'domain/usecases/sign_in_with_email.dart';
import 'domain/usecases/sign_in_with_google.dart';
import 'domain/usecases/sign_out.dart';
import 'domain/usecases/sign_up_with_email.dart';
import 'presentation/controllers/auth_controller.dart';

class AuthDependencies {
  const AuthDependencies._();

  static AuthController createController() {
    final remoteDataSource = FirebaseAuthRemoteDataSource(
      firebaseAuth: FirebaseAuth.instance,
      googleSignIn: GoogleSignIn.instance,
    );
    final repository = AuthRepositoryImpl(remoteDataSource);

    return AuthController(
      signInWithEmail: SignInWithEmail(repository),
      signInWithGoogle: SignInWithGoogle(repository),
      signUpWithEmail: SignUpWithEmail(repository),
      signOut: SignOut(repository),
    );
  }
}
