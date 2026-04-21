import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/technician_model.dart';

class TechnicianRemoteDataSource {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<List<TechnicianModel>> getTechnicians() async {
    final snapshot = await firestore.collection('technicians').get();
    return snapshot.docs
        .map((doc) => TechnicianModel.fromJson(doc.data()))
        .toList();
  }

  Future<TechnicianModel> getTechnicianById(String id) async {
    final doc = await firestore.collection('technicians').doc(id).get();
    return TechnicianModel.fromJson(doc.data() as Map<String, dynamic>);
  }

  Future<void> addTechnician(TechnicianModel technician) async {
    await firestore.collection('technicians').add(technician.toJson());
  }

  Future<void> updateTechnician(TechnicianModel technician) async {
    await firestore
        .collection('technicians')
        .doc(technician.id)
        .update(technician.toJson());
  }

  Future<void> deleteTechnician(String id) async {
    await firestore.collection('technicians').doc(id).delete();
  }
}
