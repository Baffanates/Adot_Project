import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/insight/domain/entities/category_entity.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/entities/topic_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/active_channels_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_insights_by_topic_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class InsightRepository {
  Future<Either<Failure, List<TopicEntity>>> getRecentActiveChannels({
    required ActiveChannelsParams activeChannelsParams,
  });
  Future<Either<Failure, List<CategoryEntity>>> getAllCategories();
  Future<Either<Failure, TopicEntity>> getInsightsByTopic({
    required InsightParms insightParms,
  });
  Future<Either<Failure, InsightEntity>> getSingleInsight({
    required SingleInsightParams insightParms,
  });
  Future<Either<Failure, List<InsightEntity>>> getTodaysInsights();
  Future<Either<Failure, List<InsightEntity>>> getSavedInsights();
  Future<Either<Failure, List<InsightEntity>>> getSearchedInsights(
      SearchParams params);
  Future<Either<Failure, void>> saveInsight({
    required SingleInsightParams insightParms,
  });
  Future<Either<Failure, void>> markAsRead({
    required SingleInsightParams insightParms,
  });
}
