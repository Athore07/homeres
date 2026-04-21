import '../../data/models/service_model.dart';

abstract class ServiceRepository {
  Future<List<ServiceModel>> getAllServices();
  Future<ServiceModel> getServiceById(String id);
  Future<void> createService(ServiceModel service);
  Future<void> updateService(ServiceModel service);
  Future<void> deleteService(String id);
  Future<List<ServiceModel>> searchServices(String query);
}
