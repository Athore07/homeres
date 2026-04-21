class BookingEntity {
  final String id;
  final String customerId;
  final String sProviderId;
  final String serviceId;
  final String status;
  final DateTime bookingDate;
  final String customerLocation;

  BookingEntity({
    required this.id,
    required this.customerId,
    required this.sProviderId,
    required this.serviceId,
    required this.status,
    required this.bookingDate,
    required this.customerLocation,
  });
}
