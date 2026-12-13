import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/notifications/domain/entity/notification_entity.dart';
import 'package:dartz/dartz.dart';

abstract class NotificationRepository {
  Future<Either<Failure, List<NotificationEntity>>> getNotifications();
  Future<Either<Failure, void>> deleteNotification(String id);
}
