import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/data/services/firebase_service.dart';
import '../../data/datasources/admin_remote_datasource.dart';
import '../../data/repositories/admin_repository_impl.dart';
import '../../domain/repositories/admin_repository.dart';
import '../../domain/usecases/admins_usecase.dart';

final firebaseServiceProvider = Provider<FirebaseService>((ref) {
  return FirebaseService();
});

final adminRemoteDataSourceProvider = Provider<AdminRemoteDataSource>((ref) {
  ref.watch(firebaseServiceProvider);
  return AdminRemoteDataSource();
});

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepositoryImpl(
    remoteDataSource: ref.read(adminRemoteDataSourceProvider),
  );
});

final adminsUseCaseProvider = Provider<AdminsUseCase>((ref) {
  return AdminsUseCase(repository: ref.read(adminRepositoryProvider));
});
