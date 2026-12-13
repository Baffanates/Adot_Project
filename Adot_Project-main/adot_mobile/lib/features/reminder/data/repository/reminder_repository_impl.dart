import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/reminder/data/data_source/reminder_local_data_source.dart';
import 'package:adot_mobile/features/reminder/data/data_source/reminder_remote_data_source.dart';
import 'package:adot_mobile/features/reminder/data/model/appointment_model.dart';
import 'package:adot_mobile/features/reminder/data/model/medication_model.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/update_checklist_usecase.dart';
import 'package:dartz/dartz.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  ReminderRemoteDataSource dataSource;
  ReminderLocalDataSource localDataSource;
  NetworkInfo networkInfo;
  ReminderRepositoryImpl({
    required this.dataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, void>> createAppointment(
      AppointmentParams params) async {
    try {
      await dataSource.createAppointment(params);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteAppointment(String id) async {
    try {
      await dataSource.deleteAppointment(id);
      if (await networkInfo.isConnected) {
        final result = await dataSource.getAppointments();
        await localDataSource.cacheAppointments(result);
      }
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> editAppointment(
      AppointmentParams params) async {
    try {
      await dataSource.editAppointment(params);
      if (await networkInfo.isConnected) {
        final result = await dataSource.getAppointments();
        await localDataSource.cacheAppointments(result);
      }
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> createMedication(
      MedicationParams params) async {
    try {
      await dataSource.createMedication(params);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteMedication(String id) async {
    try {
      await dataSource.deleteMedication(id);
      if (await networkInfo.isConnected) {
        final result = await dataSource.getMedications();
        await localDataSource.cacheMedication(result);
      }
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> editMedication(MedicationParams params) async {
    try {
      await dataSource.editMedication(params);
      if (await networkInfo.isConnected) {
        final result = await dataSource.getMedications();
        await localDataSource.cacheMedication(result);
      }
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<AppointmentModel>>> getAppointments() async {
    try {
      if (await networkInfo.isConnected) {
        final result = await dataSource.getAppointments();
        await localDataSource.cacheAppointments(result);
        return Right(result);
      } else {
        final result = await localDataSource.getAppointments();
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<MedicationModel>>> getMedications() async {
    try {
      if (await networkInfo.isConnected) {
        final result = await dataSource.getMedications();
        await localDataSource.cacheMedication(result);
        return Right(result);
      } else {
        final result = await localDataSource.getMedications();
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateChecklist(CheckListParams params) async {
    try {
      final result = await dataSource.updateChecklist(params);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
