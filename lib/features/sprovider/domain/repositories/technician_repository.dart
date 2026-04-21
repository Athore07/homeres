import '../entities/technicians_entity.dart';

abstract class TechnicianRepository {
  Future<List<TechniciansEntity>> getTechnicians();
  Future<TechniciansEntity> getTechnicianById(String id);
  Future<void> addTechnician(TechniciansEntity technician);
  Future<void> updateTechnician(TechniciansEntity technician);
  Future<void> deleteTechnician(String id);
}
