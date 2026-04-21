import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/service_model.dart';

class ServiceRemoteDatasource {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<List<ServiceModel>> getServices() async {
    try {
      final snapshot = await firestore.collection('services').get();

      return snapshot.docs
          .map((doc) => ServiceModel.fromJson(doc.id, doc.data()))
          .toList();
    } on FirebaseException catch (e) {
      throw Exception('Failed to fetch services: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred');
    }
  }

  Future<List<ServiceModel>> searchServices(String query) async {
    try {
      final snapshot = await firestore
          .collection('services')
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThanOrEqualTo: '$query\uf8ff')
          .get();

      return snapshot.docs
          .map((doc) => ServiceModel.fromJson(doc.id, doc.data()))
          .toList();
    } on FirebaseException catch (e) {
      throw Exception('Failed to search services: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred');
    }
  }

  Future<ServiceModel> getServiceById(String id) async {
    try {
      final doc = await firestore.collection('services').doc(id).get();

      if (!doc.exists) {
        throw Exception('Service not found');
      }

      return ServiceModel.fromJson(doc.id, doc.data()!);
    } on FirebaseException catch (e) {
      throw Exception('Failed to fetch service: ${e.message}');
    }
  }

  Future<void> createService(ServiceModel service) async {
    try {
      await firestore
          .collection('services')
          .doc(service.id)
          .set(service.toJson());
    } on FirebaseException catch (e) {
      throw Exception('Failed to create service: ${e.message}');
    }
  }

  Future<void> updateService(String id, ServiceModel service) async {
    try {
      await firestore.collection('services').doc(id).update(service.toJson());
    } on FirebaseException catch (e) {
      throw Exception('Failed to update service: ${e.message}');
    }
  }

  Future<void> deleteService(String id) async {
    try {
      await firestore.collection('services').doc(id).delete();
    } on FirebaseException catch (e) {
      throw Exception('Failed to delete service: ${e.message}');
    }
  }
}
