import 'package:firebase_auth/firebase_auth.dart';

import '../services/auth_service.dart';

class AuthRepository {
  const AuthRepository(this._authService);

  final AuthService _authService;

  /// Current authenticated user
  User? get currentUser => _authService.currentUser;

  /// Authentication state changes
  Stream<User?> get authStateChanges => _authService.authStateChanges;

  /// Register a new account
  Future<UserCredential> register({
    required String email,
    required String password,
    String? displayName,
  }) async {
    final credential = await _authService.register(
      email: email,
      password: password,
    );

    if (displayName != null && displayName.trim().isNotEmpty) {
      await _authService.updateDisplayName(displayName.trim());
    }

    return credential;
  }

  /// Login
  Future<UserCredential> login({
    required String email,
    required String password,
  }) {
    return _authService.signIn(
      email: email,
      password: password,
    );
  }

  /// Logout
  Future<void> logout() {
    return _authService.signOut();
  }

  /// Forgot password
  Future<void> resetPassword(String email) {
    return _authService.sendPasswordResetEmail(email);
  }

  /// Refresh current user
  Future<void> reloadUser() {
    return _authService.reloadUser();
  }
}
