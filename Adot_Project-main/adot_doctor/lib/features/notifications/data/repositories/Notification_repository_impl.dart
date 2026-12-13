import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/notifications/data/datasource/notification_remote_datasouce.dart';
import 'package:adot_doctor/features/notifications/domain/entity/notification_entity.dart';
import 'package:adot_doctor/features/notifications/domain/repository/notification_repository.dart';
import 'package:dartz/dartz.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRemoteDatasource remoteDatasource;

  NetworkInfo networkInfo;

  NotificationRepositoryImpl(
      {required this.remoteDatasource, required this.networkInfo});

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications() async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      } else {
        var notifications = await remoteDatasource.getNotifications();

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
