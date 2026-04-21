import '../entities/customer_entity.dart';
import '../repositories/customer_repository.dart';

class CustomersUseCase {
  final CustomerRepository repository;

  CustomersUseCase({required this.repository});

  Future<List<CustomerEntity>> getCustomers() async {
    return await repository.getCustomers();
  }

  Future<List<CustomerEntity>> searchCustomers(String query) async {
    return await repository.searchCustomers(query);
  }

  Future<CustomerEntity> getCustomerById(String id) async {
    return await repository.getCustomerById(id);
  }

  Future<void> addCustomer(CustomerEntity customer) async {
    await repository.addCustomer(customer);
  }

  Future<void> updateCustomer(CustomerEntity customer) async {
    await repository.updateCustomer(customer);
  }

  Future<void> deleteCustomer(String id) async {
    await repository.deleteCustomer(id);
  }
}
