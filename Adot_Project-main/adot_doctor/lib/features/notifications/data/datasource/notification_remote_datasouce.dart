import 'dart:convert';

import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/notifications/data/model/notification_model.dart';
import 'package:adot_doctor/features/notifications/domain/entity/notification_entity.dart';
import 'package:http/http.dart' as http;

abstract class NotificationRemoteDatasource {
  Future<List<NotificationEntity>> getNotifications();
  Future<void> deleteNotification(String id);
}

class NotificationRemoteDatasourceImpl implements NotificationRemoteDatasource {
  String? get token => UserSimplePrefernce.getToken();
  http.Client client;

  NotificationRemoteDatasourceImpl({required this.client});

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    try {
      final response = await client.get(
        Uri.parse(''),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      final result = jsonDecode(response.body);
      print(result);
      print(response.body);
      List<NotificationEntity> notificationList = [];
      for (int i = 0; i < result['data'].length; i++) {
        notificationList.add(NotificationModel.fromJson(result['data'][i]));
      }
      return notificationList;
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> deleteNotification(String id) async {
    try {
      final response = await client.delete(
        Uri.parse("$id"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      print(response.statusCode);
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }
}
