import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/appointment/data/data_source/appointment_remote_data_source.dart';
import 'package:adot_doctor/features/appointment/data/model/all_appointment_model.dart';
import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/repository/appointment_repository.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_upcoming_appointment.dart';
import 'package:dartz/dartz.dart';

class AppointmentRepositoryImpl implements AppointmentRepository {
  AppointmentRemoteDataSource dataSource;
  NetworkInfo networkInfo;
  AppointmentRepositoryImpl({
    required this.dataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, void>> createAppointment(
      AppointmentParams params) async {
    try {
      if (await networkInfo.isConnected) {
        await dataSource.createAppointment(params);
        return const Right(null);
      } else {
        return Left(NetworkFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteAppointment(String id) async {
    try {
      if (await networkInfo.isConnected) {
        await dataSource.deleteAppointment(id);
        return const Right(null);
      } else {
        return Left(NetworkFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> editAppointment(
      AppointmentParams params) async {
    try {
      if (await networkInfo.isConnected) {
        await dataSource.editAppointment(params);
        return const Right(null);
      } else {
        return Left(NetworkFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<AppointmentEntity>>> getAppointments(
      GetAppointmentParams params) async {
    try {
      if (await networkInfo.isConnected) {
        final result = await dataSource.getAppointments(params);
        return Right(result);
      } else {
        return Left(NetworkFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }
  
  @override
  Future<Either<Failure, AllAppointmentModel>> getAllAppointments(GetAppointmentParams params)async {
    try {
      if (await networkInfo.isConnected) {
        final result = await dataSource.getAllAppointments(params);
        return Right(result);
      } else {
        return Left(NetworkFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, AppointmentEntity>> getUpcomingAppointment(GetUpcomingAppointmentParams params) async{
    try {
      if (await networkInfo.isConnected) {
        final result = await dataSource.getUpcomingAppointment(params);
        return Right(result);
      } else {
        return Left(NetworkFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }
  
  @override
  Future<Either<Failure, AllAppointmentModel>> getAppointmentsInNext30Days() async {
    try {
      if (await networkInfo.isConnected) {
        final result = await dataSource.getAppointmentsInNext30Days();
        return Right(result);
      } else {
        return Left(NetworkFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
