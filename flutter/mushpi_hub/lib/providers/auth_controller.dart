import 'package:flutter/foundation.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mushpi_hub/providers/auth_provider.dart';

@immutable
class AuthState {
  final bool isLoading;
  final String? errorMessage;

  const AuthState({
    this.isLoading = false,
    this.errorMessage,
  });

  AuthState copyWith({
    bool? isLoading,
    String? errorMessage,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class AuthController extends StateNotifier<AuthState> {
  AuthController(this._ref) : super(const AuthState());

  final Ref _ref;

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    state = const AuthState(isLoading: true);

    try {
      await _ref.read(authRepositoryProvider).login(
            email: email.trim(),
            password: password,
          );

      state = const AuthState();

      return true;
    } on FirebaseAuthException catch (e) {
      state = AuthState(
        errorMessage: _firebaseMessage(e),
      );

      return false;
    } catch (_) {
      state = const AuthState(
        errorMessage: 'An unexpected error occurred.',
      );

      return false;
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    String? displayName,
  }) async {
    state = const AuthState(isLoading: true);

    try {
      await _ref.read(authRepositoryProvider).register(
            email: email.trim(),
            password: password,
            displayName: displayName,
          );

      state = const AuthState();

      return true;
    } on FirebaseAuthException catch (e) {
      state = AuthState(
        errorMessage: _firebaseMessage(e),
      );

      return false;
    } catch (_) {
      state = const AuthState(
        errorMessage: 'An unexpected error occurred.',
      );

      return false;
    }
  }

  Future<void> logout() async {
    await _ref.read(authRepositoryProvider).logout();
  }

  Future<void> resetPassword(String email) async {
    await _ref.read(authRepositoryProvider).resetPassword(
          email.trim(),
        );
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  String _firebaseMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Please enter a valid email address.';

      case 'user-not-found':
        return 'No account exists for this email address.';

      case 'wrong-password':
        return 'Incorrect password.';

      case 'invalid-credential':
        return 'Invalid email or password.';

      case 'email-already-in-use':
        return 'An account already exists with this email address.';

      case 'weak-password':
        return 'Password must be at least 6 characters long.';

      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';

      case 'network-request-failed':
        return 'Network error. Please check your connection.';

      default:
        return e.message ?? 'Authentication failed.';
    }
  }
}

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>(
  (ref) => AuthController(ref),
);
