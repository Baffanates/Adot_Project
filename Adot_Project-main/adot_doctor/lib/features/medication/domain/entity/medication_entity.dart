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
  DateTime endDate;
  bool isActive;

  MedicationEntity({
    this.id,
    required this.name,
    required this.type,
    required this.dosage,
    required this.time,
    required this.mealTime,
    required this.frequency,
    required this.reminder,
    required this.startDate,
    required this.endDate,
    required this.isActive
  });

  @override
  String toString() {
    return 'MedicationEntity(name: $name , id: $id)';
  }
}
