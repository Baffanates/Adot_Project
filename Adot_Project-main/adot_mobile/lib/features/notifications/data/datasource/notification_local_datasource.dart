import 'dart:convert';

import 'package:adot_mobile/features/notifications/data/model/notification_model.dart';
import 'package:adot_mobile/features/notifications/domain/entity/notification_entity.dart';
import 'package:hive/hive.dart';

abstract class NotificationLocalDatasource {
  Future<List<NotificationEntity>> getNotificationFromLocal();
  Future<void> saveNotificationToLocal(NotificationEntity notification);
}

class NotificationLocalDatasourceImpl implements NotificationLocalDatasource {
  @override
  Future<List<NotificationEntity>> getNotificationFromLocal() async {
    try {
      var box = await Hive.openBox('notification');
      var notification = box.values;
      if (notification.isEmpty) {
        return [];
      } else {
        return notification.map((e) => NotificationModel.fromJson(e)).toList();
      }
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<void> saveNotificationToLocal(NotificationEntity notification) async {
    try {
      var box = await Hive.openBox('notification');

      await box.put(
          notification.id,
          jsonEncode({
            'id': notification.id,
            'title': notification.title,
            'description': notification.body,
            'scheduledTime': notification.date.toIso8601String()
          }));
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }
}
