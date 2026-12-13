import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:adot_doctor/features/contraction_timer/domain/usecases/get_contraction_timers_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class ContractionTimerRepository {
  Future<Either<Failure, List<ContractionSessionModel>>> getContractionTimers(ContractionParams params );
}
