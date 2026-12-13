class DoctorEntity{
  final String documentId;
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String fieldOfSpecialization;
  final int yearOfExperince;
  final String timeAvailablity;
  final bool requestStatus;


  DoctorEntity({
    required this.documentId,
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.fieldOfSpecialization,
    required this.yearOfExperince,
    required this.timeAvailablity,
    required this.requestStatus
  });
}