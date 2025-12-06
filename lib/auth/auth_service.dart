import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Signup
  Future<UserCredential> signUpWithEmailAndPass(String email, password) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw e.code;
    }
  }

  // Signin
  Future<UserCredential> signInWithEmailAndPass(String email, password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw e.code;
    }
  }

  // Logout
  Future<void> signOut() async {
    return await _auth.signOut();
  }

  // ✅ Get current user
  User? getCurrentUser() {
    return _auth.currentUser;
  }
}
