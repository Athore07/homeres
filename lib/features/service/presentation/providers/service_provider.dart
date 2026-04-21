import 'package:homeres_app/features/service/data/models/service_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/service_entity.dart';
import '../../domain/usecases/service_usecase.dart';
import 'service_providers.dart';

part 'service_provider.g.dart'; // This will be generated

// Service State
class ServiceState {
  final List<ServiceEntity> services;
  final bool isLoading;
  final String? error;

  const ServiceState({
    required this.services,
    this.isLoading = false,
    this.error,
  });

  ServiceState copyWith({
    List<ServiceEntity>? services,
    bool? isLoading,
    String? error,
  }) {
    return ServiceState(
      services: services ?? this.services,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  // Factory method for initial state
  factory ServiceState.initial() {
    return const ServiceState(services: []);
  }
}

// Using @riverpod annotation for code generation
@riverpod
class ServiceNotifier extends _$ServiceNotifier {
  // Get use case from ref
  ServiceUseCase get _serviceUseCase => ref.read(serviceUseCaseProvider);

  @override
  ServiceState build() {
    // Load services when notifier is created
    loadServices();
    return ServiceState.initial();
  }

  Future<void> loadServices() async {
    // Prevent multiple loads
    if (state.isLoading) return;

    try {
      state = state.copyWith(isLoading: true, error: null);
      final services = await _serviceUseCase.getServices();
      state = state.copyWith(services: services, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> refreshServices() async {
    await loadServices();
  }

  Future<void> addService(ServiceModel service) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      await _serviceUseCase.addService(service);
      await loadServices(); // Refresh the list after adding
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateService(ServiceModel service) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      await _serviceUseCase.updateService(service);
      await loadServices(); // Refresh the list after updating
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> deleteService(String serviceId) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      await _serviceUseCase.deleteService(serviceId);
      await loadServices(); // Refresh the list after deleting
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> clearError() async {
    state = state.copyWith(error: null);
  }
}
