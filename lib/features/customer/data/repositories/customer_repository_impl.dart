import '../../domain/entities/customer_entity.dart';
import '../../domain/repositories/customer_repository.dart';
import '../datasources/customer_remote_datasource.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  final CustomerRemoteDataSource remoteDataSource;

  CustomerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CustomerEntity>> getCustomers() async {
    return await remoteDataSource.getCustomers();
  }

  @override
  Future<List<CustomerEntity>> searchCustomers(String query) async {
    return await remoteDataSource.searchCustomers(query);
  }

  @override
  Future<CustomerEntity> getCustomerById(String id) async {
    return await remoteDataSource.getCustomerById(id);
  }

  @override
  Future<void> addCustomer(CustomerEntity customer) async {
    await remoteDataSource.addCustomer(customer as dynamic);
  }

  @override
  Future<void> updateCustomer(CustomerEntity customer) async {
    await remoteDataSource.updateCustomer(customer as dynamic);
  }

  @override
  Future<void> deleteCustomer(String id) async {
    await remoteDataSource.deleteCustomer(id);
  }
}
