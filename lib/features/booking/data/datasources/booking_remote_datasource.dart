import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/booking_model.dart';

class BookingRemoteDataSource {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<List<BookingModel>> getBookings() async {
    final snapshot = await firestore.collection('bookings').get();
    return snapshot.docs
        .map((doc) => BookingModel.fromJson(doc.data()))
        .toList();
  }

  Future<BookingModel> getBookingById(String id) async {
    final doc = await firestore.collection('bookings').doc(id).get();
    return BookingModel.fromJson(doc.data() as Map<String, dynamic>);
  }

  Future<void> createBooking(BookingModel booking) async {
    await firestore.collection('bookings').add(booking.toJson());
  }

  Future<void> updateBooking(BookingModel booking) async {
    await firestore
        .collection('bookings')
        .doc(booking.id)
        .update(booking.toJson());
  }

  Future<void> deleteBooking(String id) async {
    await firestore.collection('bookings').doc(id).delete();
  }
}
