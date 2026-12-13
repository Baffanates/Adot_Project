import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:dartz/dartz.dart';

import 'insight_repository_mock.mocks.dart';


void main() {
  late GetSearchedInsightsUseCase useCase;
  late MockInsightRepository mockRepository;

  setUp(() {
    mockRepository = MockInsightRepository();
    useCase = GetSearchedInsightsUseCase(insightRepository: mockRepository);
  });

  final searchParams = SearchParams(searchQuery: 'query', insightType: 'type');
  final insights = <InsightEntity>[]; 

  test('should get a list of insight entities from the repository', () async {
    // Arrange
    when(mockRepository.getSearchedInsights(searchParams)).thenAnswer((_) async => Right(insights));

    // Act
    final result = await useCase(searchParams);

    // Assert
    expect(result, Right(insights));
    verify(mockRepository.getSearchedInsights(searchParams));
    verifyNoMoreInteractions(mockRepository);
  });
}
