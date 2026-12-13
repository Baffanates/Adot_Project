import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_mobile/features/kick_counter/domain/repository/kick_counter_repository.dart';
import 'package:dartz/dartz.dart';

class GetKickListUsecase extends UseCase<List<KickEntity>, GetKickListParam> {
  final KickCounterRepository _repository;
  GetKickListUsecase(this._repository);

  @override
  Future<Either<Failure, List<KickEntity>>> call(GetKickListParam params) =>
      _repository.getKickList();
}

class GetKickListParam {}
