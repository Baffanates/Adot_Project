import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/entities/topic_entity.dart';
import 'package:adot_mobile/features/insight/domain/repositories/insight_repository.dart';
import 'package:dartz/dartz.dart';

class ActiveChannelsUseCase
    implements UseCase<List<TopicEntity>, ActiveChannelsParams> {
  InsightRepository insightRepository;
  ActiveChannelsUseCase({
    required this.insightRepository,
  });

  @override
  Future<Either<Failure, List<TopicEntity>>> call(
      ActiveChannelsParams params) async {
    return await insightRepository.getRecentActiveChannels(
      activeChannelsParams: params,
    );
  }
}

class ActiveChannelsParams extends Params {
  int threshold;
  ActiveChannelsParams({
    required this.threshold,
  });

  @override
  List<Object?> get props => [];
}
