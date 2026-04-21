import '../entities/admin_entity.dart';
import '../repositories/admin_repository.dart';

class AdminsUseCase {
  final AdminRepository repository;

  AdminsUseCase({required this.repository});

  Future<List<AdminEntity>> getAdmins() async {
    return await repository.getAdmins();
  }

  Future<List<AdminEntity>> searchAdmins(String query) async {
    return await repository.searchAdmins(query);
  }

  Future<AdminEntity> getAdminById(String id) async {
    return await repository.getAdminById(id);
  }

  Future<void> addAdmin(AdminEntity admin) async {
    await repository.addAdmin(admin);
  }

  Future<void> updateAdmin(AdminEntity admin) async {
    await repository.updateAdmin(admin);
  }

  Future<void> deleteAdmin(String id) async {
    await repository.deleteAdmin(id);
  }
}
