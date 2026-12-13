import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/repositories/insight_repository.dart';
import 'package:dartz/dartz.dart';

class GetTodaysInsightsUseCase extends UseCase<List<InsightEntity>, NoParams> {
  GetTodaysInsightsUseCase({
    required this.insightRepository,
  });

  final InsightRepository insightRepository;

  @override
  Future<Either<Failure, List<InsightEntity>>> call(NoParams params) async {
    return await insightRepository.getTodaysInsights();
  }
}
