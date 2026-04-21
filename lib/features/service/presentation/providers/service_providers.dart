import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/service_remote_datasource.dart';
import '../../data/repositories/service_repository_impl.dart';
import '../../domain/repositories/service_repository.dart';
import '../../domain/usecases/service_usecase.dart';

final serviceRemoteDataSourceProvider = Provider<ServiceRemoteDatasource>((
  ref,
) {
  return ServiceRemoteDatasource();
});

final serviceRepositoryProvider = Provider<ServiceRepository>((ref) {
  return ServiceRepositoryImpl(
    remoteDataSource: ref.read(serviceRemoteDataSourceProvider),
  );
});

final serviceUseCaseProvider = Provider<ServiceUseCase>((ref) {
  return ServiceUseCase(repository: ref.read(serviceRepositoryProvider));
});
