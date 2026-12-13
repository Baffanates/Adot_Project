class PatientNoteEntity {
  final String id;
  final String note;
  final String doctor;
  final String title;
  final String patient;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  PatientNoteEntity({
    required this.id,
    required this.note,
    required this.doctor,
    required this.title,
    required this.patient,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });
}
