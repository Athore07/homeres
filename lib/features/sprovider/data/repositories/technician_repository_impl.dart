import '../../domain/entities/technicians_entity.dart';
import '../../domain/repositories/technician_repository.dart';
import '../../data/datasources/technician_remote_datasource.dart';

class TechnicianRepositoryImpl implements TechnicianRepository {
  final TechnicianRemoteDataSource remoteDataSource;

  TechnicianRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<TechniciansEntity>> getTechnicians() async {
    return await remoteDataSource.getTechnicians();
  }

  @override
  Future<TechniciansEntity> getTechnicianById(String id) async {
    return await remoteDataSource.getTechnicianById(id);
  }

  @override
  Future<void> addTechnician(TechniciansEntity technician) async {
    await remoteDataSource.addTechnician(technician as dynamic);
  }

  @override
  Future<void> updateTechnician(TechniciansEntity technician) async {
    await remoteDataSource.updateTechnician(technician as dynamic);
  }

  @override
  Future<void> deleteTechnician(String id) async {
    await remoteDataSource.deleteTechnician(id);
  }
}
