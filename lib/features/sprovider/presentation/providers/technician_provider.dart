import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/technicians_entity.dart';
import '../../domain/usecases/technician_usecase.dart';
import 'technician_providers.dart';

part 'technician_provider.g.dart'; // This will be generated

// Technician State
class TechnicianState {
  final List<TechniciansEntity> technicians;
  final bool isLoading;
  final String? error;

  const TechnicianState({
    required this.technicians,
    this.isLoading = false,
    this.error,
  });

  TechnicianState copyWith({
    List<TechniciansEntity>? technicians,
    bool? isLoading,
    String? error,
  }) {
    return TechnicianState(
      technicians: technicians ?? this.technicians,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  // Factory method for initial state
  factory TechnicianState.initial() {
    return const TechnicianState(technicians: []);
  }
}

// Using @riverpod annotation for code generation
@riverpod
class TechnicianNotifier extends _$TechnicianNotifier {
  // Get use case from ref
  TechnicianUseCase get _technicianUseCase =>
      ref.read(technicianUseCaseProvider);

  @override
  TechnicianState build() {
    // Load technicians when notifier is created
    loadTechnicians();
    return TechnicianState.initial();
  }

  Future<void> loadTechnicians() async {
    // Prevent multiple loads
    if (state.isLoading) return;

    try {
      state = state.copyWith(isLoading: true, error: null);
      final technicians = await _technicianUseCase.getTechnicians();
      state = state.copyWith(technicians: technicians, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addTechnician(TechniciansEntity technician) async {
    try {
      await _technicianUseCase.addTechnician(technician);
      loadTechnicians(); // Refresh list after adding
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> updateTechnician(TechniciansEntity technician) async {
    try {
      await _technicianUseCase.updateTechnician(technician);
      loadTechnicians(); // Refresh list after updating
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> deleteTechnician(String id) async {
    try {
      await _technicianUseCase.deleteTechnician(id);
      loadTechnicians(); // Refresh list after deleting
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}
