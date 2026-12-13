import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/pregnancy_data_entity.dart';
import 'package:dartz/dartz.dart';

abstract class DashboardRepository {
  Future<Either<Failure, PregnancyDataEntity>> getPregnancyData();
  Future<Either<Failure, DidYouKnowEntity>> getDidYouKnowInfo();
  Future<Either<Failure, DidYouKnowEntity>> getDidYouKnowInfoByDay(
      {required int day});
}
