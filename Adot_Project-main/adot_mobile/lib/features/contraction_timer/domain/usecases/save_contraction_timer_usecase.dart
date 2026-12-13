import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_timer_entity.dart';
import 'package:adot_mobile/features/contraction_timer/domain/repositories/contraction_timer_repository.dart';
import 'package:dartz/dartz.dart';

class SaveContractionTimerUseCase
    implements UseCase<void, ContractionTimerParams> {
  ContractionTimerRepository contractionTimerRepository;
  SaveContractionTimerUseCase({
    required this.contractionTimerRepository,
  });
  @override
  Future<Either<Failure, void>> call(ContractionTimerParams params) {
    return contractionTimerRepository.saveContractionTimer(params);
  }
}

class ContractionTimerParams {
  List<ContractionTimerEntity> contractionTimers;
  ContractionTimerParams({
    required this.contractionTimers,
  });
}
