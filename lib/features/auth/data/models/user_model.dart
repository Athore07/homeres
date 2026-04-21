import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({required super.id, required super.name, required super.email});

  factory UserModel.fromFirebase(String id, String displayName, String email) {
    return UserModel(id: id, name: displayName, email: email);
  }
}
