import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';

import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class AddBloodPressureUsecase
    extends UseCase<BloodPressureEntity, AddBloodPressureParam> {
  VitalsRepository _repository;
  AddBloodPressureUsecase(this._repository);
  @override
  Future<Either<Failure, BloodPressureEntity>> call(
          AddBloodPressureParam params) =>
      _repository.addBloodPressureLevel(
        bloodPressureEntity: BloodPressureEntity(
            userId: params.userId,
            unit: params.unit,
            systolic: params.systolic,
            diastolic: params.diastolic,
            createdAt: params.createdAt,
            updatedAt: params.updatedAt),
      );
}

class AddBloodPressureParam {
  String? userId;
  String unit;
  int systolic;
  int diastolic;
  DateTime createdAt;
  DateTime? updatedAt;
  AddBloodPressureParam(
      {this.userId,
      required this.unit,
      required this.createdAt,
      this.updatedAt,
      required this.diastolic,
      required this.systolic});
}
