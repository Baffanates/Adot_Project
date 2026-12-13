import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/notifications/domain/repository/notification_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteNotificationUsecase
    extends UseCase<void, DeleteNotificationParams> {
  final NotificationRepository repository;

  DeleteNotificationUsecase(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteNotificationParams params) async {
    return await repository.deleteNotification(params.notificationId);
  }
}

class DeleteNotificationParams {
  final String notificationId;

  DeleteNotificationParams(this.notificationId);
}
