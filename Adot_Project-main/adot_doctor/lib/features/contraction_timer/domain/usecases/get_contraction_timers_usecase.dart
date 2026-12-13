import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:adot_doctor/features/contraction_timer/domain/repositories/contraction_timer_repository.dart';
import 'package:dartz/dartz.dart';

class GetContractionTimersUseCase
    implements UseCase<List<ContractionSessionModel>, ContractionParams> {
  final ContractionTimerRepository _contractionTimerRepository;

  GetContractionTimersUseCase(this._contractionTimerRepository);

  @override
  Future<Either<Failure, List<ContractionSessionModel>>> call(
      ContractionParams params) async {
    return await _contractionTimerRepository.getContractionTimers(params);
  }
}

class ContractionParams {
  final String patientId;

  ContractionParams(this.patientId);
}
