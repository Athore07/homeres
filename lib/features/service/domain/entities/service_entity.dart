class ServiceEntity {
  final String id;
  final String name;
  final String icon;
  final double? price;
  final String description;
  final String? category;

  const ServiceEntity({
    required this.id,
    required this.name,
    required this.icon,
    this.price,
    required this.description,
    this.category,
  });
}
