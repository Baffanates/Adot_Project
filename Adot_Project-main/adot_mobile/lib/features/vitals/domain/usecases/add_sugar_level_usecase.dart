import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class AddSugarLevelUsecase
    extends UseCase<SugarLevelEntity, AddSugarLevelParam> {
  VitalsRepository _repository;
  AddSugarLevelUsecase(this._repository);
  @override
  Future<Either<Failure, SugarLevelEntity>> call(AddSugarLevelParam params) =>
      _repository.addSugarLevel(
        sugarLevelEntity: SugarLevelEntity(
            userId: params.userId,
            unit: params.unit,
            value: params.value,
            createdAt: params.createdAt,
            updatedAt: params.updatedAt),
      );
}

class AddSugarLevelParam {
  String? userId;
  String unit;
  int value;
  DateTime createdAt;
  DateTime? updatedAt;
  AddSugarLevelParam(
      {this.userId,
      required this.unit,
      required this.createdAt,
      this.updatedAt,
      required this.value});
}
