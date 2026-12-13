import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class EditBloodPressureUsecase
    extends UseCase<BloodPressureEntity, EditBloodPresureParam> {
  VitalsRepository _repository;
  EditBloodPressureUsecase(this._repository);

  @override
  Future<Either<Failure, BloodPressureEntity>> call(params) =>
      _repository.editBloodPressureLevel(
          bloodPressureEntity: BloodPressureEntity(
              id: params.id,
              userId: params.userId,
              unit: params.unit,
              createdAt: params.createdAt,
              systolic: params.systolic,
              diastolic: params.diastolic,
              updatedAt: params.updatedAt));
}

class EditBloodPresureParam {
  String id;
  String? userId;
  String unit;
  int systolic;
  int diastolic;
  DateTime updatedAt;
  DateTime createdAt;
  EditBloodPresureParam(
      {required this.id,
      this.userId,
      required this.createdAt,
      required this.unit,
      required this.updatedAt,
      required this.diastolic,
      required this.systolic});
}
