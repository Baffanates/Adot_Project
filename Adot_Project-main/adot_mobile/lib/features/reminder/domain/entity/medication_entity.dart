class MedicationEntity {
  String? id;
  String name;
  String type;
  String dosage;
  DateTime time;
  String mealTime;
  String frequency;
  String reminder;
  DateTime startDate;

  MedicationEntity({
    this.id,
    required this.name,
    required this.type,
    required this.dosage,
    required this.time,
    required this.mealTime,
    required this.frequency,
    required this.reminder,
    required this.startDate
  });

  @override
  String toString() {
    return 'MedicationEntity(name: $name , id: $id)';
  }
}
