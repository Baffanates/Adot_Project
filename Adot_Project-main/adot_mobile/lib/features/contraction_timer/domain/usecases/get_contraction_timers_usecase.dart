import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:adot_mobile/features/contraction_timer/domain/repositories/contraction_timer_repository.dart';
import 'package:dartz/dartz.dart';

class GetContractionTimersUseCase
    implements UseCase<List<ContractionSessionModel>, NoParams> {
  final ContractionTimerRepository _contractionTimerRepository;

  GetContractionTimersUseCase(this._contractionTimerRepository);

  @override
  Future<Either<Failure, List<ContractionSessionModel>>> call(
      NoParams params) async {
    return await _contractionTimerRepository.getContractionTimers();
  }
}
