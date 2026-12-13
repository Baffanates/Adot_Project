import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/repositories/insight_repository.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/single_insight/single_insight_bloc.dart';
import 'package:dartz/dartz.dart';

class GetSingleInsightUseCase
    extends UseCase<InsightEntity, SingleInsightParams> {
  InsightRepository insightRepository;
  GetSingleInsightUseCase({
    required this.insightRepository,
  });

  @override
  Future<Either<Failure, InsightEntity>> call(SingleInsightParams params) {
    return insightRepository.getSingleInsight(
      insightParms: params,
    );
  }
}

class SingleInsightParams {
  String insightId;
  SingleInsightLoaded? insight;
  SingleInsightParams({
    required this.insightId,
    this.insight,
  });
}
