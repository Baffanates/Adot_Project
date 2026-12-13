import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/notifications/data/datasource/notification_local_datasource.dart';
import 'package:adot_mobile/features/notifications/data/datasource/notification_remote_datasouce.dart';
import 'package:adot_mobile/features/notifications/domain/entity/notification_entity.dart';
import 'package:adot_mobile/features/notifications/domain/repository/notification_repository.dart';
import 'package:dartz/dartz.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRemoteDatasource remoteDatasource;
  NotificationLocalDatasource localDatasource;
  NetworkInfo networkInfo;

  NotificationRepositoryImpl(
      {required this.remoteDatasource,
      required this.localDatasource,
      required this.networkInfo});

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications() async {
    try {
      if (!await networkInfo.isConnected) {
        return Right(await localDatasource.getNotificationFromLocal());
      } else {
        var notifications = await remoteDatasource.getNotifications();
        for (var notification in notifications) {
          await localDatasource.saveNotificationToLocal(notification);
        }
        return Right(notifications);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  Future<Either<Failure, void>> deleteNotification(String id) async {
    try {
      await remoteDatasource.deleteNotification(id);
      return Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
