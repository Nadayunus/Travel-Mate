import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:travel_app_demo/model/auth_fire_model.dart';

class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<String?> registerUser(AuthModel user) async {
    try {
      UserCredential credential = await auth.createUserWithEmailAndPassword(
        email: user.email,
        password: user.password!,
      );

      user.id = credential.user!.uid;

      await firestore.collection('users').doc(user.id).set(user.toFirebase());
      return null; // success
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<String?> loginUser(String email, String password) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<void> logout() async {
    await auth.signOut();
  }
Future<AuthModel?> getCurrentUser() async {
  try {
    User? firebaseUser = FirebaseAuth.instance.currentUser;
    if (firebaseUser != null) {
      return AuthModel(
        id: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        name: firebaseUser.displayName ?? firebaseUser.email?.split('@').first ?? 'User',
      );
    }
    return null;
  } catch (e) {
    print('Error getting current user: $e');
    return null;
  }
}

  User? get currentUser => auth.currentUser;
}
