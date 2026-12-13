import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/vitals/data/data_sources/remote_datasource/Vital_remote_datasource.dart';
import 'package:adot_mobile/features/vitals/data/data_sources/remote_datasource/vital_local_datasource.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/bp_graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class VitalRepositoryImplementation extends VitalsRepository {
  VitalRemoteDatasource _remote;
  NetworkInfo networkInfo;
  VitalLocalDataSource localDataSource;
  VitalRepositoryImplementation(
      this._remote, this.networkInfo, this.localDataSource);
  @override
  Future<Either<Failure, WeightEntity>> addWeight(
      {required WeightEntity weightEntity}) async {
    try {
      final result = await _remote.addWeight(weightEntity);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteWeight(String weightId) async {
    try {
      final result = await _remote.deleteWeight(weightId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, WeightEntity>> editWeight(
      {required WeightEntity weightEntity}) async {
    try {
      final result = await _remote.editWeight(weightEntity);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<WeightEntity>>> getWeightList() async {
    try {
      if (!await networkInfo.isConnected) {
        final result = await localDataSource.getWeightList();
        if (result != null) {
          return Right(result);
        }
        return Left(ServerFailure());
      } else {
        final result = await _remote.getWeightList();
        await localDataSource.deleteAllWeight();
        for (var weight in result) {
          await localDataSource.addWeight(weight);
        }
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, BloodPressureEntity>> addBloodPressureLevel(
      {required BloodPressureEntity bloodPressureEntity}) async {
    try {
      final result = await _remote.addBloodPressureLevel(bloodPressureEntity);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, SugarLevelEntity>> addSugarLevel(
      {required SugarLevelEntity sugarLevelEntity}) async {
    try {
      final result = await _remote.addSugarLevel(sugarLevelEntity);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteBloodPressurelever(
      String bloodPressureId) async {
    try {
      final result = await _remote.deleteBloodPressureLevel(bloodPressureId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteSugarlever(String sugarLevelId) async {
    try {
      final result = await _remote.deleteSugarLevel(sugarLevelId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, BloodPressureEntity>> editBloodPressureLevel(
      {required BloodPressureEntity bloodPressureEntity}) async {
    try {
      final result = await _remote.editBloodPressureLevel(bloodPressureEntity);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, SugarLevelEntity>> editSugarLevel(
      {required SugarLevelEntity sugarLevelEntity}) async {
    try {
      final result = await _remote.editSugarLevel(sugarLevelEntity);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<BloodPressureEntity>>>
      getBloodPressureList() async {
    try {
      if (!await networkInfo.isConnected) {
        final result = await localDataSource.getBloodPressureList();
        if (result != null) {
          return Right(result);
        }
        return Left(ServerFailure());
      } else {
        final result = await _remote.getBloodPressureList();
        await localDataSource.deleteAllBloodPressure();
        for (var bloodbp in result) {
          await localDataSource.addBloodPressureLevel(bloodbp);
        }
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<SugarLevelEntity>>> getSugarLevelList() async {
    try {
      if (!await networkInfo.isConnected) {
        final result = await localDataSource.getSugarLevelList();
        if (result != null) {
          return Right(result);
        }
        return Left(ServerFailure());
      } else {
        final result = await _remote.getSugarLevelList();
        await localDataSource.deleteAllSugarLevel();
        for (var sugarLevel in result) {
          await localDataSource.addSugarLevel(sugarLevel);
        }
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<GraphEntity>>> getWeightGraphElement(
      {required int month, required int year}) async {
    try {
      final result =
          await _remote.getWeightGraphElement(month: month, year: year);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<GraphEntity>>> getSugarGraphElement(
      {required int month, required int year}) async {
    try {
      final result =
          await _remote.getSugarGraphElement(month: month, year: year);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<BpGraphEntity>>> getBpGraphElement(
      {required int month, required int year}) async {
    try {
      final result = await _remote.getBpGraphElement(month: month, year: year);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
