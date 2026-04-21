class TechniciansEntity {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String location;
  final String? profilePictureUrl;
  final String? specialization;
  final double? rating;
  final int? completedJobs;
  final String? bio;
  final List<String>? skills;
  final List<String>? certifications;
  final bool isAvailable;

  TechniciansEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.location,
    this.profilePictureUrl,
    this.specialization,
    this.rating,
    this.completedJobs,
    this.bio,
    this.skills,
    this.certifications,
    required this.isAvailable,
  });
}
