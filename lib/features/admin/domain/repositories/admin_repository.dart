import '../entities/admin_entity.dart';

abstract class AdminRepository {
  Future<List<AdminEntity>> getAdmins();
  Future<List<AdminEntity>> searchAdmins(String query);
  Future<AdminEntity> getAdminById(String id);
  Future<void> addAdmin(AdminEntity admin);
  Future<void> updateAdmin(AdminEntity admin);
  Future<void> deleteAdmin(String id);
}
