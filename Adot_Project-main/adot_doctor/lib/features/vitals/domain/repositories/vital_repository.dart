import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/vitals/domain/entity/blood_pressure_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/bp_graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/sugar_level_entity.dart';
import 'package:adot_doctor/features/vitals/domain/entity/weightEntity.dart';
import 'package:dartz/dartz.dart';

abstract class VitalsRepository {
  Future<Either<Failure, List<WeightEntity>>> getWeightList(
      {required String patientId});
  Future<Either<Failure, List<BloodPressureEntity>>> getBloodPressureList(
      {required String patientId});
  Future<Either<Failure, List<SugarLevelEntity>>> getSugarLevelList(
      {required String patientId});
  Future<Either<Failure, List<GraphEntity>>> getWeightGraphElement(
      {required int month, required int year, required String patientId});
  Future<Either<Failure, List<GraphEntity>>> getSugarGraphElement(
      {required int month, required int year, required String patientId});
  Future<Either<Failure, List<BpGraphEntity>>> getBpGraphElement(
      {required int month, required int year, required String patientId});
}
