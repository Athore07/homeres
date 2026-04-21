import '../../domain/entities/technicians_entity.dart';

class TechnicianModel extends TechniciansEntity {
  TechnicianModel({
    required super.id,
    required super.name,
    required super.email,
    required super.specialization,
    required super.phone,
    required super.address,
    required super.location,
    required super.isAvailable,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phoneNumber': phone,
      'specialization': specialization,
      'location': location,
    };
  }

  factory TechnicianModel.fromJson(Map<String, dynamic> json) {
    return TechnicianModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phoneNumber'],
      specialization: json['specialization'],
      location: json['location'],
      address: '',
      isAvailable: false,
    );
  }
}
