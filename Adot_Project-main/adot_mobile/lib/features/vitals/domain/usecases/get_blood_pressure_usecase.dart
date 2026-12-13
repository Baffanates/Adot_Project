import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class GetBloodPressureListUsecase
    extends UseCase<List<BloodPressureEntity>, GetBloodPressureParam> {
  VitalsRepository _repository;
  GetBloodPressureListUsecase(this._repository);
  @override
  Future<Either<Failure, List<BloodPressureEntity>>> call(
          GetBloodPressureParam params) =>
      _repository.getBloodPressureList();
}

class GetBloodPressureParam {}
