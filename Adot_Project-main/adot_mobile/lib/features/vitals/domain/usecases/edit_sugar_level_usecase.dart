import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:dartz/dartz.dart';

class EditSugarLevelUsecase
    extends UseCase<SugarLevelEntity, EditSugarLevelParam> {
  VitalsRepository _repository;
  EditSugarLevelUsecase(this._repository);

  @override
  Future<Either<Failure, SugarLevelEntity>> call(params) =>
      _repository.editSugarLevel(
          sugarLevelEntity: SugarLevelEntity(
              id: params.id,
              userId: params.userId,
              unit: params.unit,
              value: params.value,
              createdAt: params.createdAt,
              updatedAt: params.updatedAt));
}

class EditSugarLevelParam {
  String id;
  String? userId;
  String unit;
  int value;
  DateTime updatedAt;
  DateTime createdAt;
  EditSugarLevelParam(
      {required this.id,
      this.userId,
      required this.unit,
      required this.createdAt,
      required this.updatedAt,
      required this.value});
}
