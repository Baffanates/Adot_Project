import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/entities/topic_entity.dart';
import 'package:adot_mobile/features/insight/domain/repositories/insight_repository.dart';
import 'package:dartz/dartz.dart';

class GetInsightsByTopicUseCase implements UseCase<TopicEntity, InsightParms> {
  InsightRepository insightRepository;
  GetInsightsByTopicUseCase({
    required this.insightRepository,
  });
  @override
  Future<Either<Failure, TopicEntity>> call(InsightParms params) {
    return insightRepository.getInsightsByTopic(
      insightParms: params,
    );
  }
}

class InsightParms {
  String topidId;
  InsightParms({
    required this.topidId,
  });
}
