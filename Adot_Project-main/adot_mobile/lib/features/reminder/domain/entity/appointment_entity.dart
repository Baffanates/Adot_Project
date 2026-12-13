import 'package:adot_mobile/features/reminder/domain/entity/checklist_item_entity.dart';

class AppointmentEntity {
  String? id;
  String title;
  String description;
  DateTime date;
  DateTime time;
  String frequency;
  String reminder;
  List<ChecklistItemEntity> checklist;

  AppointmentEntity({
    this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.frequency,
    required this.reminder,
    required this.checklist,
  });

  @override
  String toString() {
    return 'Appointment{id: $id, title: $title, description: $description, date: $date, time: $time, frequency: $frequency, reminder: $reminder}';
  }
}
