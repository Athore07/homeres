import '../../domain/entities/service_entity.dart';

class ServiceModel extends ServiceEntity {
  ServiceModel({
    required super.id,
    required super.name,
    required super.icon,
    super.price,
    required super.description,
    super.category,
  });

  factory ServiceModel.fromJson(String id, Map<String, dynamic> json) {
    return ServiceModel(
      id: id,
      name: json['name'],
      icon: json['icon'],
      price: json['price'],
      description: json['description'],
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "icon": icon,
      "price": price,
      "description": description,
    };
  }

  factory ServiceModel.fromEntity(ServiceEntity entity) {
    return ServiceModel(
      id: entity.id,
      name: entity.name,
      icon: entity.icon,
      price: entity.price,
      description: entity.description,
      category: entity.category,
    );
  }

  Map<String, dynamic> toEntity() {
    return {
      "name": name,
      "icon": icon,
      "price": price,
      "description": description,
      "category": category,
    };
  }
}
