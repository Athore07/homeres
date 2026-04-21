import '../repositories/service_repository.dart';
import '../../data/models/service_model.dart';

class ServiceUseCase {
  final ServiceRepository repository;

  ServiceUseCase({required this.repository});

  Future<List<ServiceModel>> getServices() async {
    return await repository.getAllServices();
  }

  Future<List<ServiceModel>> searchServices(String query) async {
    return await repository.searchServices(query);
  }

  Future<ServiceModel> getServiceById(String id) async {
    return await repository.getServiceById(id);
  }

  Future<void> addService(ServiceModel service) async {
    await repository.createService(service);
  }

  Future<void> updateService(ServiceModel service) async {
    await repository.updateService(service);
  }

  Future<void> deleteService(String id) async {
    await repository.deleteService(id);
  }
}
