import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/save_contraction_timer_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class ContractionTimerRepository {
  Future<Either<Failure, void>> saveContractionTimer(
    ContractionTimerParams contractionTimerParams,
  );
  Future<Either<Failure, List<ContractionSessionModel>>> getContractionTimers();
}
