import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/vitals/data/data_source/vitals_remote_data_source.dart';
import 'package:adot_doctor/features/vitals/domain/entity/blood_pressure_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/bp_graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/sugar_level_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/weightEntity.dart';
import 'package:adot_doctor/features/vitals/domain/repositories/vital_repository.dart';
import 'package:dartz/dartz.dart';

/// [VitalRepositoryImpl] is the implementation of [VitalRepository]
class VitalsRepositoryImpl implements VitalsRepository {
  final VitalsRemoteDatasource _remote;
  NetworkInfo networkInfo;
  VitalsRepositoryImpl(this._remote, this.networkInfo);

  @override
  Future<Either<Failure, List<BloodPressureEntity>>> getBloodPressureList(
      {required String patientId}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      } else {
        final result = await _remote.getBloodPressureList(patientId: patientId);
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<BpGraphEntity>>> getBpGraphElement(
      {required int month,
      required int year,
      required String patientId}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      } else {
        final result = await _remote.getBpGraphElement(
            year: year, month: month, patientId: patientId);
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<GraphEntity>>> getSugarGraphElement(
      {required int month,
      required int year,
      required String patientId}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      } else {
        final result = await _remote.getSugarGraphElement(
            year: year, month: month, patientId: patientId);
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<SugarLevelEntity>>> getSugarLevelList(
      {required String patientId}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      } else {
        final result = await _remote.getSugarLevelList(patientId: patientId);
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<GraphEntity>>> getWeightGraphElement(
      {required int month,
      required int year,
      required String patientId}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      } else {
        final result = await _remote.getWeightGraphElement(
            year: year, month: month, patientId: patientId);
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<WeightEntity>>> getWeightList(
      {required String patientId}) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      } else {
        final result = await _remote.getWeightList(patientId: patientId);
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
