import 'package:firebase_auth/firebase_auth.dart';
import 'package:shop_t/db/db_helpers.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static User? get currentUser => _auth.currentUser;

  static Future<void> logout() async {
    await _auth.signOut();
  }

  static Future<bool> loginAdmin(String email, String password) async {
    // try {
    //   return userCredential.user;
    // } on FirebaseAuthException catch (e) {
    //   throw Exception(e.message);
    // }
    UserCredential userCredential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Check if the user is an admin
    return DBHelpers.isAdmin(userCredential.user!.uid);

    // return userCredential.user != null;
  }
}
