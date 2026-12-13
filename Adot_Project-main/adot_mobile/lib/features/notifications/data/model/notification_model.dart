import 'package:adot_mobile/features/notifications/domain/entity/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  NotificationModel(
      {required super.id,
      required super.title,
      required super.body,
      required super.date});
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['_id'],
      title: json['title'],
      body: json['description'],
      date: DateTime.parse(json['scheduledTime']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'date': date.toIso8601String(),
    };
  }
}
