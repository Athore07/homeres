import '../../../../core/network/firebase_service.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  final FirebaseService firebaseService = FirebaseService();

  Future<UserModel> signIn(String email, String password) async {
    final user = await firebaseService.signInWithEmail(email, password);
    return UserModel.fromFirebase(user!.uid, user.email!, user.displayName!);
  }

  Future<UserModel> signUp(String email, String password) async {
    final user = await firebaseService.signUpWithEmail(email, password);
    return UserModel.fromFirebase(user!.uid, user.email!, user.displayName!);
  }

  Future<UserModel?> getCurrentUser() async {
    final user = firebaseService.getCurrentUser();
    if (user != null) {
      return UserModel.fromFirebase(user.uid, user.email!, user.displayName!);
    }
    return null;
  }

  static Future<void> signOut() async {
    await FirebaseService.signOut();
  }
}
