import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/bp_graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/graph_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:dartz/dartz.dart';

abstract class VitalsRepository {
  Future<Either<Failure, List<WeightEntity>>> getWeightList();
  Future<Either<Failure, WeightEntity>> editWeight(
      {required WeightEntity weightEntity});
  Future<Either<Failure, void>> deleteWeight(String weightId);
  Future<Either<Failure, WeightEntity>> addWeight(
      {required WeightEntity weightEntity});
//sugar
  Future<Either<Failure, List<SugarLevelEntity>>> getSugarLevelList();
  Future<Either<Failure, SugarLevelEntity>> editSugarLevel(
      {required SugarLevelEntity sugarLevelEntity});
  Future<Either<Failure, void>> deleteSugarlever(String sugarLevelId);
  Future<Either<Failure, SugarLevelEntity>> addSugarLevel(
      {required SugarLevelEntity sugarLevelEntity});

  //blood pressure
  Future<Either<Failure, List<BloodPressureEntity>>> getBloodPressureList();
  Future<Either<Failure, BloodPressureEntity>> editBloodPressureLevel(
      {required BloodPressureEntity bloodPressureEntity});
  Future<Either<Failure, void>> deleteBloodPressurelever(
      String bloodPressureId);
  Future<Either<Failure, BloodPressureEntity>> addBloodPressureLevel(
      {required BloodPressureEntity bloodPressureEntity});

  Future<Either<Failure, List<GraphEntity>>> getWeightGraphElement(
      {required int month, required int year});

  Future<Either<Failure, List<GraphEntity>>> getSugarGraphElement(
      {required int month, required int year});
  Future<Either<Failure, List<BpGraphEntity>>> getBpGraphElement(
      {required int month, required int year});
}
