import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/customer_model.dart';

class CustomerRemoteDataSource {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<List<CustomerModel>> getCustomers() async {
    final snapshot = await firestore.collection('customers').get();
    return snapshot.docs
        .map((doc) => CustomerModel.fromJson(doc.data()))
        .toList();
  }

  Future<List<CustomerModel>> searchCustomers(String query) async {
    final snapshot = await firestore
        .collection('customers')
        .where('name', isGreaterThanOrEqualTo: query)
        .where('name', isLessThanOrEqualTo: '$query\uf8ff')
        .get();

    return snapshot.docs
        .map((doc) => CustomerModel.fromJson(doc.data()))
        .toList();
  }

  Future<CustomerModel> getCustomerById(String id) async {
    final doc = await firestore.collection('customers').doc(id).get();
    return CustomerModel.fromJson(doc.data() as Map<String, dynamic>);
  }

  Future<void> addCustomer(CustomerModel customer) async {
    await firestore.collection('customers').add(customer.toJson());
  }

  Future<void> updateCustomer(CustomerModel customer) async {
    await firestore
        .collection('customers')
        .doc(customer.id)
        .update(customer.toJson());
  }

  Future<void> deleteCustomer(String id) async {
    await firestore.collection('customers').doc(id).delete();
  }
}
