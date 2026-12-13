import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class AddWeightusecase extends UseCase<WeightEntity, AddWeightParam> {
  VitalsRepository _repository;
  AddWeightusecase(this._repository);
  @override
  Future<Either<Failure, WeightEntity>> call(AddWeightParam params) =>
      _repository.addWeight(
        weightEntity: WeightEntity(
            userId: params.userId,
            unit: params.unit,
            value: params.value,
            createdAt: params.createdAt,
            updatedAt: params.updatedAt),
      );
}

class AddWeightParam {
  String? userId;
  String unit;
  double value;
  DateTime createdAt;
  DateTime? updatedAt;
  AddWeightParam(
      {this.userId,
      required this.unit,
      required this.createdAt,
      this.updatedAt,
      required this.value});
}
