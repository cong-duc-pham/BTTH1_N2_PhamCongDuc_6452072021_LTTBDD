import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/errors/auth_failure.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_remote_data_source.dart';
import '../models/app_user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  const AuthRepositoryImpl(this.remoteDataSource);

  @override
  Stream<AppUser?> authStateChanges() {
    return remoteDataSource.authStateChanges().map((user) {
      if (user == null) return null;
      return AppUserModel.fromFirebase(user);
    });
  }

  @override
  Future<AppUser> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await remoteDataSource.signInWithEmail(
        email: email,
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw const AuthFailure('Khong the dang nhap. Vui long thu lai.');
      }
      return AppUserModel.fromFirebase(user);
    } on FirebaseAuthException catch (error) {
      throw AuthFailure(_mapFirebaseAuthMessage(error));
    }
  }

  @override
  Future<AppUser> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await remoteDataSource.signUpWithEmail(
        email: email,
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw const AuthFailure('Khong the tao tai khoan. Vui long thu lai.');
      }

      await remoteDataSource.updateDisplayName(name);
      return AppUserModel.fromFirebase(user);
    } on FirebaseAuthException catch (error) {
      throw AuthFailure(_mapFirebaseAuthMessage(error));
    }
  }

  @override
  Future<AppUser> signInWithGoogle() async {
    try {
      final credential = await remoteDataSource.signInWithGoogle();
      final user = credential.user;
      if (user == null) {
        throw const AuthFailure('Khong the dang nhap Google. Vui long thu lai.');
      }
      return AppUserModel.fromFirebase(user);
    } on GoogleSignInException catch (error) {
      throw AuthFailure(_mapGoogleSignInMessage(error));
    } on FirebaseAuthException catch (error) {
      throw AuthFailure(_mapFirebaseAuthMessage(error));
    }
  }

  @override
  Future<void> signOut() => remoteDataSource.signOut();

  String _mapGoogleSignInMessage(GoogleSignInException error) {
    switch (error.code) {
      case GoogleSignInExceptionCode.canceled:
        return 'Ban da huy dang nhap Google.';
      case GoogleSignInExceptionCode.clientConfigurationError:
      case GoogleSignInExceptionCode.providerConfigurationError:
        return 'Google Sign-In chua duoc cau hinh dung. Hay them SHA-1/SHA-256 vao Firebase va tai lai google-services.json.';
      case GoogleSignInExceptionCode.uiUnavailable:
        return 'Khong the mo man hinh dang nhap Google.';
      default:
        return error.description ?? 'Khong the dang nhap Google. Vui long thu lai.';
    }
  }

  String _mapFirebaseAuthMessage(FirebaseAuthException error) {
    switch (error.code) {
      case 'invalid-email':
        return 'Email khong hop le.';
      case 'user-disabled':
        return 'Tai khoan nay da bi vo hieu hoa.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email hoac mat khau khong dung.';
      case 'email-already-in-use':
        return 'Email nay da duoc dang ky.';
      case 'weak-password':
        return 'Mat khau can toi thieu 6 ky tu.';
      case 'network-request-failed':
        return 'Khong co ket noi mang. Vui long thu lai.';
      case 'invalid-api-key':
        return 'Firebase API key chua dung. Hay cap nhat lib/firebase_options.dart bang cau hinh Firebase that.';
      default:
        return error.message ?? 'Da co loi xay ra. Vui long thu lai.';
    }
  }
}
