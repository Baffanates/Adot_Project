import 'package:adot_mobile/features/reminder/domain/entity/medication_entity.dart';

class MedicationModel extends MedicationEntity {
  MedicationModel(
      {super.id,
      required super.name,
      required super.type,
      required super.dosage,
      required super.time,
      required super.mealTime,
      required super.frequency,
      required super.reminder,
      required super.startDate});

  factory MedicationModel.fromJson(Map<String, dynamic> json) {
    return MedicationModel(
      id: json['headEvent'],
      name: json['name'],
      type: json['type'],
      dosage: json['dosage'] ?? '',
      time: DateTime.parse(json['time']),
      mealTime: json['mealTime'] ?? "After Meal",
      frequency: json['frequency'] ?? "Every Day",
      reminder: json['reminder'] ?? "10 min",
      startDate: DateTime.parse(json['startDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'headEvent': id,
      'name': name,
      'type': type,
      'dosage': dosage,
      'time': time.toIso8601String(),
      'mealTime': mealTime,
      'frequency': frequency,
      'reminder': reminder,
      'startDate': startDate.toIso8601String(),
    };
  }
}
