import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/insight/data/data_sources/insight_local_data_source.dart';
import 'package:adot_mobile/features/insight/data/data_sources/insight_remote_data_source.dart';
import 'package:adot_mobile/features/insight/data/models/category_model.dart';
import 'package:adot_mobile/features/insight/data/models/insight_model.dart';
import 'package:adot_mobile/features/insight/data/models/topic_model.dart';
import 'package:adot_mobile/features/insight/data/repositories/insight_repository_impl.dart';
import 'package:adot_mobile/features/insight/domain/usecases/active_channels_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_insights_by_topic_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/core/error/exceptions.dart';

import 'insight_repository_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<NetworkInfoImpl>(),
  MockSpec<InsightRemoteDataSourceImpl>(),
  MockSpec<InsightLocalDataSourceImpl>(),
])
void main() {
  late InsightRepositoryImpl insightRepository;
  late MockInsightRemoteDataSourceImpl mockRemoteDataSource;
  late MockNetworkInfoImpl mockNetworkInfo;

  setUp(() {
    mockRemoteDataSource = MockInsightRemoteDataSourceImpl();
    mockNetworkInfo = MockNetworkInfoImpl();
    insightRepository = InsightRepositoryImpl(
      insightRemoteDataSource: mockRemoteDataSource,
      networkInfo: mockNetworkInfo,
    );
  });

  group('getRecentActiveChannels', () {
    final activeChannelsParams = ActiveChannelsParams(threshold: 10);

    test(
        'should return a list of TopicModel when the call to remote data source is successful',
        () async {
      // Arrange
      final expectedResponse = [
        TopicModel(
            id: '',
            description: '',
            progress: 1,
            rank: 1,
            thumbnailImage: '',
            title: '',
            insights: [])
      ]; // Mocked response
      when(mockRemoteDataSource.getRecentActiveChannels(
              activeChannelsParams: activeChannelsParams))
          .thenAnswer((_) async => expectedResponse);

      // Act
      final result = await insightRepository.getRecentActiveChannels(
          activeChannelsParams: activeChannelsParams);

      // Assert
      expect(result.isRight(), true);
      expect(result.getOrElse(() => []), equals(expectedResponse));
      verify(mockRemoteDataSource.getRecentActiveChannels(
          activeChannelsParams: activeChannelsParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test(
        'should return a ServerFailure when the call to remote data source is unsuccessful',
        () async {
      // Arrange
      final serverException =
          ServerException(errorMessage: 'Server error message');
      when(mockRemoteDataSource.getRecentActiveChannels(
              activeChannelsParams: activeChannelsParams))
          .thenThrow(serverException);

      // Act
      final result = await insightRepository.getRecentActiveChannels(
          activeChannelsParams: activeChannelsParams);

      // Assert
      expect(result.isLeft(), true);
      verify(mockRemoteDataSource.getRecentActiveChannels(
          activeChannelsParams: activeChannelsParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test('should return a ServerFailure when an unknown error occurs',
        () async {
      // Arrange
      final unknownError = Exception('Unknown error occurred');
      when(mockRemoteDataSource.getRecentActiveChannels(
              activeChannelsParams: activeChannelsParams))
          .thenThrow(unknownError);

      // Act
      final result = await insightRepository.getRecentActiveChannels(
          activeChannelsParams: activeChannelsParams);

      // Assert
      expect(result.isLeft(), true);
      verify(mockRemoteDataSource.getRecentActiveChannels(
          activeChannelsParams: activeChannelsParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });
  });

  group('getAllCategories', () {
    test(
        'should return a list of CategoryModel when the call to remote data source is successful',
        () async {
      // Arrange
      final expectedResponse = [
        CategoryModel(rank: 1, title: '', topics: [], description: '', id: '')
      ]; // Mocked response
      when(mockRemoteDataSource.getAllCategories())
          .thenAnswer((_) async => expectedResponse);

      // Act
      final result = await insightRepository.getAllCategories();

      // Assert
      expect(result.isRight(), true);
      expect(result.getOrElse(() => []), equals(expectedResponse));
      verify(mockRemoteDataSource.getAllCategories());
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test(
        'should return a ServerFailure when the call to remote data source is unsuccessful',
        () async {
      // Arrange
      final serverException =
          ServerException(errorMessage: 'Server error message');
      when(mockRemoteDataSource.getAllCategories()).thenThrow(serverException);

      // Act
      final result = await insightRepository.getAllCategories();

      // Assert
      expect(result.isLeft(), true);
      verify(mockRemoteDataSource.getAllCategories());
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test('should return a ServerFailure when an unknown error occurs',
        () async {
      // Arrange
      final unknownError = Exception('Unknown error occurred');
      when(mockRemoteDataSource.getAllCategories()).thenThrow(unknownError);

      // Act
      final result = await insightRepository.getAllCategories();

      // Assert
      expect(result.isLeft(), true);
      verify(mockRemoteDataSource.getAllCategories());
      verifyNoMoreInteractions(mockRemoteDataSource);
    });
  });

  group('getInsightsByTopic', () {
    final insightParams = InsightParms(topidId: '');

    test(
        'should return a TopicEntity when the call to remote data source is successful',
        () async {
      // Arrange
      final expectedResponse = TopicModel(
          id: '',
          description: '',
          progress: 1,
          rank: 1,
          thumbnailImage: '',
          title: '',
          insights: []);
      when(mockRemoteDataSource.getInsightsByTopic(insightParms: insightParams))
          .thenAnswer((_) async => expectedResponse);

      // Act
      final result = await insightRepository.getInsightsByTopic(
          insightParms: insightParams);

      // Assert
      expect(result.isRight(), true);
      verify(
          mockRemoteDataSource.getInsightsByTopic(insightParms: insightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test(
        'should return a ServerFailure when the call to remote data source is unsuccessful',
        () async {
      // Arrange
      final serverException =
          ServerException(errorMessage: 'Server error message');
      when(mockRemoteDataSource.getInsightsByTopic(insightParms: insightParams))
          .thenThrow(serverException);

      // Act
      final result = await insightRepository.getInsightsByTopic(
          insightParms: insightParams);

      // Assert
      expect(result.isLeft(), true);
      verify(
          mockRemoteDataSource.getInsightsByTopic(insightParms: insightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test('should return a ServerFailure when an unknown error occurs',
        () async {
      // Arrange
      final unknownError = Exception('Unknown error occurred');
      when(mockRemoteDataSource.getInsightsByTopic(insightParms: insightParams))
          .thenThrow(unknownError);

      // Act
      final result = await insightRepository.getInsightsByTopic(
          insightParms: insightParams);

      // Assert
      expect(result.isLeft(), true);
      verify(
          mockRemoteDataSource.getInsightsByTopic(insightParms: insightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });
  });

  group('getSingleInsight', () {
    final singleInsightParams = SingleInsightParams(
        insightId: ''); // Create necessary parameters for testing

    test(
        'should return an InsightModel when the call to remote data source is successful',
        () async {
      // Arrange
      final expectedResponse = InsightModel.testData;
      when(mockRemoteDataSource.getSingleInsight(
              insightParms: singleInsightParams))
          .thenAnswer((_) async => expectedResponse);

      // Act
      final result = await insightRepository.getSingleInsight(
          insightParms: singleInsightParams);

      // Assert
      expect(result.isRight(), true);
      expect(result.getOrElse(() => InsightModel.testData),
          equals(expectedResponse));
      verify(mockRemoteDataSource.getSingleInsight(
          insightParms: singleInsightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test(
        'should return a ServerFailure when the call to remote data source is unsuccessful',
        () async {
      // Arrange
      final serverException =
          ServerException(errorMessage: 'Server error message');
      when(mockRemoteDataSource.getSingleInsight(
              insightParms: singleInsightParams))
          .thenThrow(serverException);

      // Act
      final result = await insightRepository.getSingleInsight(
          insightParms: singleInsightParams);

      // Assert
      expect(result.isLeft(), true);

      verify(mockRemoteDataSource.getSingleInsight(
          insightParms: singleInsightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test('should return a ServerFailure when an unknown error occurs',
        () async {
      // Arrange
      final unknownError = Exception('Unknown error occurred');
      when(mockRemoteDataSource.getSingleInsight(
              insightParms: singleInsightParams))
          .thenThrow(unknownError);

      // Act
      final result = await insightRepository.getSingleInsight(
          insightParms: singleInsightParams);

      // Assert
      expect(result.isLeft(), true);
      verify(mockRemoteDataSource.getSingleInsight(
          insightParms: singleInsightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });
  });

  group('getTodaysInsights', () {
    test(
        'should return a list of InsightEntity when the call to remote data source is successful',
        () async {
      // Arrange
      final expectedResponse = <InsightModel>[]; // Mocked response
      when(mockRemoteDataSource.getTodaysInsights())
          .thenAnswer((_) async => expectedResponse);

      // Act
      final result = await insightRepository.getTodaysInsights();

      // Assert
      expect(result.isRight(), true);
      expect(result.getOrElse(() => []), equals(expectedResponse));
      verify(mockRemoteDataSource.getTodaysInsights());
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test(
        'should return a ServerFailure when the call to remote data source is unsuccessful',
        () async {
      // Arrange
      final serverException =
          ServerException(errorMessage: 'Server error message');
      when(mockRemoteDataSource.getTodaysInsights()).thenThrow(serverException);

      // Act
      final result = await insightRepository.getTodaysInsights();

      // Assert
      expect(result.isLeft(), true);

      verify(mockRemoteDataSource.getTodaysInsights());
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test('should return a ServerFailure when an unknown error occurs',
        () async {
      // Arrange
      final unknownError = Exception('Unknown error occurred');
      when(mockRemoteDataSource.getTodaysInsights()).thenThrow(unknownError);

      // Act
      final result = await insightRepository.getTodaysInsights();

      // Assert
      expect(result.isLeft(), true);
      verify(mockRemoteDataSource.getTodaysInsights());
      verifyNoMoreInteractions(mockRemoteDataSource);
    });
  });

  group('getSavedInsights', () {
    test(
        'should return a list of InsightModel when the call to remote data source is successful',
        () async {
      // Arrange
      final expectedResponse = <InsightModel>[]; // Mocked response
      when(mockRemoteDataSource.getSavedInsights())
          .thenAnswer((_) async => expectedResponse);

      // Act
      final result = await insightRepository.getSavedInsights();

      // Assert
      expect(result.isRight(), true);
      expect(result.getOrElse(() => []), equals(expectedResponse));
      verify(mockRemoteDataSource.getSavedInsights());
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test(
        'should return a ServerFailure when the call to remote data source is unsuccessful',
        () async {
      // Arrange
      final serverException =
          ServerException(errorMessage: 'Server error message');
      when(mockRemoteDataSource.getSavedInsights()).thenThrow(serverException);

      // Act
      final result = await insightRepository.getSavedInsights();

      // Assert
      expect(result.isLeft(), true);
      verify(mockRemoteDataSource.getSavedInsights());
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test('should return a ServerFailure when an unknown error occurs',
        () async {
      // Arrange
      final unknownError = Exception('Unknown error occurred');
      when(mockRemoteDataSource.getSavedInsights()).thenThrow(unknownError);

      // Act
      final result = await insightRepository.getSavedInsights();

      // Assert
      expect(result.isLeft(), true);
      verify(mockRemoteDataSource.getSavedInsights());
      verifyNoMoreInteractions(mockRemoteDataSource);
    });
  });

  group('getSearchedInsights', () {
    final searchParams = SearchParams(
        insightType: '',
        searchQuery: ''); // Create necessary parameters for testing

    test(
        'should return a list of InsightEntity when the call to remote data source is successful',
        () async {
      // Arrange
      final expectedResponse = <InsightModel>[]; // Mocked response
      when(mockRemoteDataSource.getSearchedInsights(searchParams))
          .thenAnswer((_) async => expectedResponse);

      // Act
      final result = await insightRepository.getSearchedInsights(searchParams);

      // Assert
      expect(result.isRight(), true);
      expect(result.getOrElse(() => []), equals(expectedResponse));
      verify(mockRemoteDataSource.getSearchedInsights(searchParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test(
        'should return a ServerFailure when the call to remote data source is unsuccessful',
        () async {
      // Arrange
      final serverException =
          ServerException(errorMessage: 'Server error message');
      when(mockRemoteDataSource.getSearchedInsights(searchParams))
          .thenThrow(serverException);

      // Act
      final result = await insightRepository.getSearchedInsights(searchParams);

      // Assert
      expect(result.isLeft(), true);
      verify(mockRemoteDataSource.getSearchedInsights(searchParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test('should return a ServerFailure when an unknown error occurs',
        () async {
      // Arrange
      final unknownError = Exception('Unknown error occurred');
      when(mockRemoteDataSource.getSearchedInsights(searchParams))
          .thenThrow(unknownError);

      // Act
      final result = await insightRepository.getSearchedInsights(searchParams);

      // Assert
      expect(result.isLeft(), true);
      verify(mockRemoteDataSource.getSearchedInsights(searchParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });
  });

  group('saveInsight', () {
    final singleInsightParams = SingleInsightParams(
        insightId: ''); // Create necessary parameters for testing

    test(
        'should return Right void when the call to remote data source is successful',
        () async {
      // Arrange
      when(mockRemoteDataSource.saveInsight(insightParms: singleInsightParams))
          .thenAnswer((_) async => null);

      // Act
      final result = await insightRepository.saveInsight(
          insightParms: singleInsightParams);

      // Assert
      expect(result.isRight(), true);
      verify(
          mockRemoteDataSource.saveInsight(insightParms: singleInsightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test(
        'should return a ServerFailure when the call to remote data source is unsuccessful',
        () async {
      // Arrange
      final serverException =
          ServerException(errorMessage: 'Server error message');
      when(mockRemoteDataSource.saveInsight(insightParms: singleInsightParams))
          .thenThrow(serverException);

      // Act
      final result = await insightRepository.saveInsight(
          insightParms: singleInsightParams);

      // Assert
      expect(result.isLeft(), true);
      verify(
          mockRemoteDataSource.saveInsight(insightParms: singleInsightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test('should return a ServerFailure when an unknown error occurs',
        () async {
      // Arrange
      final unknownError = Exception('Unknown error occurred');
      when(mockRemoteDataSource.saveInsight(insightParms: singleInsightParams))
          .thenThrow(unknownError);

      // Act
      final result = await insightRepository.saveInsight(
          insightParms: singleInsightParams);

      // Assert
      expect(result.isLeft(), true);
      verify(
          mockRemoteDataSource.saveInsight(insightParms: singleInsightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });
  });

  group('markAsRead', () {
    final singleInsightParams = SingleInsightParams(
        insightId: ''); // Create necessary parameters for testing

    test(
        'should return Right void when the call to remote data source is successful',
        () async {
      // Arrange
      when(mockRemoteDataSource.markAsRead(insightParms: singleInsightParams))
          .thenAnswer((_) async => null);

      // Act
      final result =
          await insightRepository.markAsRead(insightParms: singleInsightParams);

      // Assert
      expect(result.isRight(), true);
      verify(
          mockRemoteDataSource.markAsRead(insightParms: singleInsightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test(
        'should return a ServerFailure when the call to remote data source is unsuccessful',
        () async {
      // Arrange
      final serverException =
          ServerException(errorMessage: 'Server error message');
      when(mockRemoteDataSource.markAsRead(insightParms: singleInsightParams))
          .thenThrow(serverException);

      // Act
      final result =
          await insightRepository.markAsRead(insightParms: singleInsightParams);

      // Assert
      expect(result.isLeft(), true);
      verify(
          mockRemoteDataSource.markAsRead(insightParms: singleInsightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test('should return a ServerFailure when an unknown error occurs',
        () async {
      // Arrange
      final unknownError = Exception('Unknown error occurred');
      when(mockRemoteDataSource.markAsRead(insightParms: singleInsightParams))
          .thenThrow(unknownError);

      // Act
      final result =
          await insightRepository.markAsRead(insightParms: singleInsightParams);

      // Assert
      expect(result.isLeft(), true);
      verify(
          mockRemoteDataSource.markAsRead(insightParms: singleInsightParams));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });
  });
}
