class HospitalEntity {
  final String id;
  final String name;
  final String? city;
  final String? country;

  HospitalEntity({
    required this.id,
    required this.name,
    this.city,
    this.country,
  });
}
