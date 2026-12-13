import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/kick_counter/domain/repository/kick_counter_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteKickUsecase extends UseCase<void, DeleteKickParam> {
  final KickCounterRepository _repository;
  DeleteKickUsecase(this._repository);
  @override
  Future<Either<Failure, void>> call(DeleteKickParam params) =>
      _repository.deleteKick(id: params.id);
}

class DeleteKickParam {
  String id;
  DeleteKickParam({required this.id});
}
