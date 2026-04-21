import '../../domain/entities/admin_entity.dart';
import '../../domain/repositories/admin_repository.dart';
import '../datasources/admin_remote_datasource.dart';

class AdminRepositoryImpl implements AdminRepository {
  final AdminRemoteDataSource remoteDataSource;

  AdminRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<AdminEntity>> getAdmins() async {
    return await remoteDataSource.getAdmins();
  }

  @override
  Future<List<AdminEntity>> searchAdmins(String query) async {
    return await remoteDataSource.searchAdmins(query);
  }

  @override
  Future<AdminEntity> getAdminById(String id) async {
    return await remoteDataSource.getAdminById(id);
  }

  @override
  Future<void> addAdmin(AdminEntity admin) async {
    await remoteDataSource.addAdmin(admin as dynamic);
  }

  @override
  Future<void> updateAdmin(AdminEntity admin) async {
    await remoteDataSource.updateAdmin(admin as dynamic);
  }

  @override
  Future<void> deleteAdmin(String id) async {
    await remoteDataSource.deleteAdmin(id);
  }
}
