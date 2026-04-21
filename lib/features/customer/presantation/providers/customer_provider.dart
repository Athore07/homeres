// providers/customer_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/customer_entity.dart';
import '../../domain/usecases/customers_usecase.dart';
import 'customer_providers.dart';

part 'customer_provider.g.dart'; // This will be generated

// Customer State
class CustomerState {
  final List<CustomerEntity> customers;
  final bool isLoading;
  final String? error;

  const CustomerState({
    required this.customers,
    this.isLoading = false,
    this.error,
  });

  CustomerState copyWith({
    List<CustomerEntity>? customers,
    bool? isLoading,
    String? error,
  }) {
    return CustomerState(
      customers: customers ?? this.customers,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  // Factory method for initial state
  factory CustomerState.initial() {
    return const CustomerState(customers: []);
  }
}

// Using @riverpod annotation for code generation
@riverpod
class CustomerNotifier extends _$CustomerNotifier {
  // Get use case from ref
  CustomersUseCase get _customersUseCase => ref.read(customersUseCaseProvider);

  @override
  CustomerState build() {
    // Load customers when notifier is created
    loadCustomers();
    return CustomerState.initial();
  }

  Future<void> loadCustomers() async {
    // Prevent multiple loads
    if (state.isLoading) return;

    try {
      state = state.copyWith(isLoading: true, error: null);
      final customers = await _customersUseCase.getCustomers();
      state = state.copyWith(
        customers: customers,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> addCustomer(CustomerEntity customer) async {
    if (state.isLoading) return;

    try {
      state = state.copyWith(isLoading: true, error: null);
      await _customersUseCase.addCustomer(customer);
      await loadCustomers();
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> updateCustomer(CustomerEntity customer) async {
    if (state.isLoading) return;

    try {
      state = state.copyWith(isLoading: true, error: null);
      await _customersUseCase.updateCustomer(customer);
      await loadCustomers();
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  Future<void> deleteCustomer(String id) async {
    if (state.isLoading) return;

    try {
      state = state.copyWith(isLoading: true, error: null);
      await _customersUseCase.deleteCustomer(id);
      await loadCustomers();
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  // Helper method to clear error
  void clearError() {
    if (state.error != null) {
      state = state.copyWith(error: null);
    }
  }
}
