import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../logging/app_logger.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<User?> signInWithEmail(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      AppLogger.info('Login succesful: ${userCredential.user!.uid}');
      return userCredential.user;
    } catch (e) {
      AppLogger.error('Error signing in: $e');
      rethrow;
    }
  }

  Future<User?> signUpWithEmail(String email, String password) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      AppLogger.info('Sign up successful: ${userCredential.user!.uid}');
      return userCredential.user;
    } catch (e) {
      AppLogger.error('Error signing up: $e');
      rethrow;
    }
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }

  CollectionReference getCollection(String path) {
    return _firestore.collection(path);
  }

  Stream<QuerySnapshot> getCollectionStream(String path) {
    return _firestore.collection(path).snapshots();
  }

  static Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }
}
