import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/notifications/domain/entity/notification_entity.dart';
import 'package:adot_doctor/features/notifications/domain/repository/notification_repository.dart';
import 'package:dartz/dartz.dart';

class GetNotificationUsecase
    extends UseCase<List<NotificationEntity>, GetNotificationUsecaseParams> {
  final NotificationRepository notificationRepository;

  GetNotificationUsecase(this.notificationRepository);

  @override
  Future<Either<Failure, List<NotificationEntity>>> call(
          GetNotificationUsecaseParams params) =>
      notificationRepository.getNotifications();
}

class GetNotificationUsecaseParams {}
