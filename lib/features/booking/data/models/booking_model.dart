import '../../domain/entities/booking_entity.dart';

class BookingModel extends BookingEntity {
  BookingModel({
    required super.id,
    required super.customerId,
    required super.sProviderId,
    required super.serviceId,
    required super.status,
    required super.bookingDate,
    required super.customerLocation,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'sProviderId': sProviderId,
      'serviceId': serviceId,
      'status': status,
      'bookingDate': bookingDate.toIso8601String(),
      'customerLocation': customerLocation,
    };
  }

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'],
      customerId: json['customerId'],
      sProviderId: json['sProviderId'],
      serviceId: json['serviceId'],
      status: json['status'],
      bookingDate: DateTime.parse(json['bookingDate']),
      customerLocation: json['customerLocation'],
    );
  }
}
