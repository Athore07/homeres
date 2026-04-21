// lib/data/repositories/service_repository_impl.dart
import '../../domain/repositories/service_repository.dart';
import '../datasources/service_remote_datasource.dart';
import '../models/service_model.dart';

class ServiceRepositoryImpl implements ServiceRepository {
  final ServiceRemoteDatasource remoteDataSource;

  ServiceRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ServiceModel>> getAllServices() async {
    return await remoteDataSource.getServices();
  }

  @override
  Future<ServiceModel> getServiceById(String id) async {
    return await remoteDataSource.getServiceById(id);
  }

  @override
  Future<void> createService(ServiceModel service) async {
    await remoteDataSource.createService(service);
  }

  @override
  Future<void> updateService(ServiceModel service) async {
    await remoteDataSource.updateService(service.id, service);
  }

  @override
  Future<void> deleteService(String id) async {
    await remoteDataSource.deleteService(id);
  }

  @override
  Future<List<ServiceModel>> searchServices(String query) async {
    return await remoteDataSource.searchServices(query);
  }
}
