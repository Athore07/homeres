import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/data/services/firebase_service.dart';
import '../../data/datasources/customer_remote_datasource.dart';
import '../../data/repositories/customer_repository_impl.dart';
import '../../domain/repositories/customer_repository.dart';
import '../../domain/usecases/customers_usecase.dart';

final firebaseServiceProvider = Provider<FirebaseService>((ref) {
  return FirebaseService();
});

// DataSource
final customerRemoteDataSourceProvider = Provider<CustomerRemoteDataSource>((
  ref,
) {
  ref.watch(firebaseServiceProvider);
  return CustomerRemoteDataSource();
});
// Repository
final customerRepositoryProvider = Provider<CustomerRepository>((ref) {
  final remoteDataSource = ref.watch(customerRemoteDataSourceProvider);
  return CustomerRepositoryImpl(remoteDataSource: remoteDataSource);
});

// UseCase
final customersUseCaseProvider = Provider<CustomersUseCase>((ref) {
  final repository = ref.watch(customerRepositoryProvider);
  return CustomersUseCase(repository: repository);
});
