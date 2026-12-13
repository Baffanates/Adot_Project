import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_mobile/features/kick_counter/domain/repository/kick_counter_repository.dart';
import 'package:dartz/dartz.dart';

class UpdateKickUseCase extends UseCase<KickEntity, UpdateKickParam> {
  KickCounterRepository _repository;
  UpdateKickUseCase(this._repository);
  @override
  Future<Either<Failure, KickEntity>> call(UpdateKickParam params) =>
      _repository.updateKick(
          entity: KickEntity(
        count: params.kickCount,
        id: params.id,
      ));
}

class UpdateKickParam {
  String id;
  int kickCount;
  UpdateKickParam({required this.id, required this.kickCount});
}
