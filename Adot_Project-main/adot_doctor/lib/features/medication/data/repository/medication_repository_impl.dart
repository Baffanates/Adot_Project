import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/medication/data/data_source/medication_remote_data_source.dart';
import 'package:adot_doctor/features/medication/data/model/medication_model.dart';
import 'package:adot_doctor/features/medication/domain/repository/medication_repository.dart';
import 'package:adot_doctor/features/medication/domain/usecase/add_medication_usecase.dart';
import 'package:adot_doctor/features/medication/domain/usecase/get_medication_usecase.dart';
import 'package:dartz/dartz.dart';

class MedicationRepositoryImpl implements MedicationRepository {
  MedicationRemoteDataSource dataSource;
  NetworkInfo networkInfo;
  MedicationRepositoryImpl({
    required this.dataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<MedicationModel>>> getMedications(
      MedicationGetParams params) async {
    try {
      if (await networkInfo.isConnected) {
        final result = await dataSource.getMedications(params);
        return Right(result);
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> createMedication(
      MedicationParams params) async {
    try {
      if (await networkInfo.isConnected) {
        final result = await dataSource.createMedication(params);
        return Right(result);
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> editMedication(MedicationParams params) async {
    try {
      if (await networkInfo.isConnected) {
        final result = await dataSource.editMedication(params);
        return Right(result);
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
