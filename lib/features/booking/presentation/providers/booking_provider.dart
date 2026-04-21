import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/booking_remote_datasource.dart';
import '../../data/models/booking_model.dart';

final bookingProvider = Provider<BookingRemoteDataSource>((ref) {
  return BookingRemoteDataSource();
});

final bookingsStreamProvider = StreamProvider<List<BookingModel>>((ref) {
  final bookingDataSource = ref.watch(bookingProvider);
  return Stream.periodic(
    Duration(seconds: 5),
  ).asyncMap((_) => bookingDataSource.getBookings());
});

final createBookingProvider = Provider((ref) {
  final bookingDataSource = ref.watch(bookingProvider);
  return (BookingModel booking) => bookingDataSource.createBooking(booking);
});
