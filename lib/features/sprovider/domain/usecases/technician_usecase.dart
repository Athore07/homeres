import '../entities/technicians_entity.dart';
import '../repositories/technician_repository.dart';

class TechnicianUseCase {
  final TechnicianRepository repository;

  TechnicianUseCase({required this.repository});

  Future<List<TechniciansEntity>> getTechnicians() async {
    return await repository.getTechnicians();
  }

  Future<TechniciansEntity> getTechnicianById(String id) async {
    return await repository.getTechnicianById(id);
  }

  Future<void> addTechnician(TechniciansEntity technician) async {
    await repository.addTechnician(technician);
  }

  Future<void> updateTechnician(TechniciansEntity technician) async {
    await repository.updateTechnician(technician);
  }

  Future<void> deleteTechnician(String id) async {
    await repository.deleteTechnician(id);
  }
}
