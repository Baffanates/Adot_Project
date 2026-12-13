import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_mobile/features/kick_counter/domain/repository/kick_counter_repository.dart';
import 'package:dartz/dartz.dart';

class AddKickUsecase extends UseCase<KickEntity, AddKickParam> {
  KickCounterRepository _repository;
  AddKickUsecase(this._repository);

  @override
  Future<Either<Failure, KickEntity>> call(AddKickParam params) =>
      _repository.addKick(entity: KickEntity(count: params.kickCount));
}

class AddKickParam {
  int kickCount;
  AddKickParam({required this.kickCount});
}
