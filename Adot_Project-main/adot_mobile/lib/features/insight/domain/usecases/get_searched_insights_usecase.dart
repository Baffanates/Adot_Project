import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/repositories/insight_repository.dart';
import 'package:dartz/dartz.dart';

class GetSearchedInsightsUseCase
    implements UseCase<List<InsightEntity>, SearchParams> {
  InsightRepository insightRepository;
  GetSearchedInsightsUseCase({required this.insightRepository});

  @override
  Future<Either<Failure, List<InsightEntity>>> call(SearchParams params) {
    return insightRepository.getSearchedInsights(params);
  }
}

class SearchParams {
  final String searchQuery;
  final String insightType;

  SearchParams({required this.searchQuery, required this.insightType});
}
