import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/repositories/insight_repository.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:dartz/dartz.dart';

class SaveInsightUsecase implements UseCase<void, SingleInsightParams> {
  InsightRepository insightRepository;
  SaveInsightUsecase({
    required this.insightRepository,
  });

  @override
  Future<Either<Failure, void>> call(SingleInsightParams params) {
    return insightRepository.saveInsight(insightParms: params);
  }
}
