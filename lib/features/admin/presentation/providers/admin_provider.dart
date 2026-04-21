import 'admin_providers.dart';
import '../../domain/entities/admin_entity.dart';
import '../../domain/usecases/admins_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_provider.g.dart';

class AdminState {
  final List<AdminEntity> admins;
  final bool isLoading;
  final String? error;

  const AdminState({required this.admins, this.isLoading = false, this.error});

  AdminState copyWith({
    List<AdminEntity>? admins,
    bool? isLoading,
    String? error,
  }) {
    return AdminState(
      admins: admins ?? this.admins,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  factory AdminState.initial() {
    return const AdminState(admins: []);
  }
}

@riverpod
class AdminNotifier extends _$AdminNotifier {
  AdminsUseCase get _adminsUseCase => ref.read(adminsUseCaseProvider);

  @override
  AdminState build() {
    loadAdmins();
    return AdminState.initial();
  }

  Future<void> loadAdmins() async {
    if (state.isLoading) return;

    try {
      state = state.copyWith(isLoading: true, error: null);
      final admins = await _adminsUseCase.getAdmins();
      state = state.copyWith(admins: admins, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> searchAdmins(String query) async {
    if (state.isLoading) return;

    try {
      state = state.copyWith(isLoading: true, error: null);
      final admins = await _adminsUseCase.searchAdmins(query);
      state = state.copyWith(admins: admins, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addAdmin(AdminEntity admin) async {
    try {
      await _adminsUseCase.addAdmin(admin);
      loadAdmins();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> updateAdmin(AdminEntity admin) async {
    try {
      await _adminsUseCase.updateAdmin(admin);
      loadAdmins();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> deleteAdmin(String id) async {
    try {
      await _adminsUseCase.deleteAdmin(id);
      loadAdmins();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void clearError() {
    if (state.error != null) {
      state = state.copyWith(error: null);
    }
  }
}
