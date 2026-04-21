class CustomerEntity {
  final String id;
  final String name;
  final String phoneNumber;
  final String? email;

  CustomerEntity({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.email,
  });
}
