import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class EditWeightUsecase extends UseCase<WeightEntity, EditWeightParam> {
  VitalsRepository _repository;
  EditWeightUsecase(this._repository);

  @override
  Future<Either<Failure, WeightEntity>> call(params) => _repository.editWeight(
      weightEntity: WeightEntity(
          id: params.id,
          userId: params.userId,
          unit: params.unit,
          value: params.value,
          createdAt: params.createdAt,
          updatedAt: params.updatedAt));
}

class EditWeightParam {
  String id;
  String? userId;
  String unit;
  double value;
  DateTime updatedAt;
  DateTime createdAt;
  EditWeightParam(
      {required this.id,
      this.userId,
      required this.unit,
      required this.updatedAt,
      required this.createdAt,
      required this.value});
}
