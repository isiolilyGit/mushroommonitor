import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  AuthService({
    FirebaseAuth? firebaseAuth,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  final FirebaseAuth _firebaseAuth;

  /// Current authenticated user
  User? get currentUser => _firebaseAuth.currentUser;

  /// Authentication state stream
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  /// Register a new user
  Future<UserCredential> register({
    required String email,
    required String password,
  }) {
    return _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  /// Login
  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) {
    return _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  /// Logout
  Future<void> signOut() {
    return _firebaseAuth.signOut();
  }

  /// Password reset
  Future<void> sendPasswordResetEmail(
    String email,
  ) {
    return _firebaseAuth.sendPasswordResetEmail(
      email: email,
    );
  }

  /// Update display name
  Future<void> updateDisplayName(
    String displayName,
  ) async {
    await currentUser?.updateDisplayName(displayName);
    await currentUser?.reload();
  }

  /// Reload current user
  Future<void> reloadUser() async {
    await currentUser?.reload();
  }
}
