import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/data/services/firebase_service.dart';
import '../../data/datasources/technician_remote_datasource.dart';
import '../../data/repositories/technician_repository_impl.dart';
import '../../domain/repositories/technician_repository.dart';
import '../../domain/usecases/technician_usecase.dart';

final firebaseServiceProvider = Provider<FirebaseService>((ref) {
  return FirebaseService();
});

// DataSource
final technicianRemoteDataSourceProvider = Provider<TechnicianRemoteDataSource>(
  (ref) {
    ref.watch(firebaseServiceProvider);
    return TechnicianRemoteDataSource();
  },
);

// Repository
final technicianRepositoryProvider = Provider<TechnicianRepository>((ref) {
  final remoteDataSource = ref.watch(technicianRemoteDataSourceProvider);
  return TechnicianRepositoryImpl(remoteDataSource: remoteDataSource);
});

// UseCase
final technicianUseCaseProvider = Provider<TechnicianUseCase>((ref) {
  final repository = ref.watch(technicianRepositoryProvider);
  return TechnicianUseCase(repository: repository);
});
