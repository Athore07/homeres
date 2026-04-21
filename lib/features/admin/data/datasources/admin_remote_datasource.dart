import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/admin_model.dart';

class AdminRemoteDataSource {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<List<AdminModel>> getAdmins() async {
    final snapshot = await firestore.collection('admins').get();
    return snapshot.docs.map((doc) => AdminModel.fromJson(doc.data())).toList();
  }

  Future<List<AdminModel>> searchAdmins(String query) async {
    final snapshot = await firestore
        .collection('admins')
        .where('name', isGreaterThanOrEqualTo: query)
        .where('name', isLessThanOrEqualTo: '$query\uf8ff')
        .get();

    return snapshot.docs.map((doc) => AdminModel.fromJson(doc.data())).toList();
  }

  Future<AdminModel> getAdminById(String id) async {
    final doc = await firestore.collection('admins').doc(id).get();
    return AdminModel.fromJson(doc.data() as Map<String, dynamic>);
  }

  Future<void> addAdmin(AdminModel admin) async {
    await firestore.collection('admins').add(admin.toJson());
  }

  Future<void> updateAdmin(AdminModel admin) async {
    await firestore.collection('admins').doc(admin.id).update(admin.toJson());
  }

  Future<void> deleteAdmin(String id) async {
    await firestore.collection('admins').doc(id).delete();
  }
}
