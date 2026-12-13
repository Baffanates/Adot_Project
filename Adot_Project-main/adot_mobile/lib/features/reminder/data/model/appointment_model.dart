import 'package:adot_mobile/features/reminder/data/model/checklist_item_model.dart';
import 'package:adot_mobile/features/reminder/domain/entity/appointment_entity.dart';
import 'package:adot_mobile/features/reminder/domain/entity/checklist_item_entity.dart';

class AppointmentModel extends AppointmentEntity {
  AppointmentModel(
      {super.id,
      required super.title,
      required super.description,
      required super.date,
      required super.time,
      required super.frequency,
      required super.reminder,
      required super.checklist});

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['headEvent'],
      title: json['title'],
      description: json['description'],
      date: DateTime.parse(json['date']),
      time: DateTime.parse(json['time']),
      frequency: json['frequency'] ?? 'Every Day',
      reminder: json['reminder'] ?? '10 min',
      checklist: json['checklist']
              ?.map<ChecklistItemEntity>(
                  (checklist) => CheckListModel.fromJson(checklist))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'headEvent': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'time': time.toIso8601String(),
      'frequency': frequency,
      'reminder': reminder,
      'checklist': checklist
          .map((e) =>
              CheckListModel(description: e.description, completed: e.completed)
                  .toJson())
          .toList()
    };
  }
}
