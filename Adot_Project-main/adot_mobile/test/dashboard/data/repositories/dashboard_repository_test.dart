import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/dashboard/data/data_sources/dashboard_local_data_source.dart';
import 'package:adot_mobile/features/dashboard/data/data_sources/dashboard_remote_data_source.dart';
import 'package:adot_mobile/features/dashboard/data/models/pregnancy_data_model.dart';
import 'package:adot_mobile/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';
import 'package:adot_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'dashboard_repository_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<DashboardRemoteDataSource>(),
  MockSpec<DashboardLocalDataSource>(),
  MockSpec<NetworkInfo>(),
])
void main() {
  late DashboardRepository dashboardRepository;
  late MockDashboardRemoteDataSource mockDashboardRemoteDataSource;
  late MockDashboardLocalDataSource mockDashboardLocalDataSource;
  late MockNetworkInfo mockNetworkInfo;

  setUp(() {
    mockDashboardRemoteDataSource = MockDashboardRemoteDataSource();
    mockDashboardLocalDataSource = MockDashboardLocalDataSource();
    mockNetworkInfo = MockNetworkInfo();
    dashboardRepository = DashboardRepositoryImpl(
      dashboardRemoteDataSource: mockDashboardRemoteDataSource,
      networkInfo: mockNetworkInfo,
      dashboardLocalDataSource: mockDashboardLocalDataSource,
    );
  });

  group('getPregnancyData', () {
    test('should return PregnancyDataModel when network is connected',
        () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      final testData = PregnancyDataModel(
        weekOfPregnancy: 1,
        trimester: 1,
        months: 1,
        remainingDays: 1,
        progressPercent: 1.0,
        smallImageUrl: 'smallImageUrl',
        largeImageUrl: 'largeImageUrl',
      );
      when(mockDashboardRemoteDataSource.getPregnancyData())
          .thenAnswer((_) async => testData);

      // Act
      final result = await dashboardRepository.getPregnancyData();

      // Assert
      expect(result, equals(Right(testData)));
      verify(mockDashboardLocalDataSource.cachePregnancyData(testData))
          .called(1);
    });

    // Test case for when network is not connected
    test(
        'should return PregnancyDataModel from local when network is not connected',
        () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      final testData = PregnancyDataModel(
        weekOfPregnancy: 1,
        trimester: 1,
        months: 1,
        remainingDays: 1,
        progressPercent: 1.0,
        smallImageUrl: 'smallImageUrl',
        largeImageUrl: 'largeImageUrl',
      );
      ;
      when(mockDashboardLocalDataSource.getCachedPregnancyData())
          .thenAnswer((_) async => testData);

      // Act
      final result = await dashboardRepository.getPregnancyData();

      // Assert
      expect(result, equals(Right(testData)));
      verifyNever(mockDashboardRemoteDataSource.getPregnancyData());
    });

    // Test case for when server exception occurs
    test('should return ServerFailure when server exception occurs', () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      const errorMessage = 'Server error';
      when(mockDashboardRemoteDataSource.getPregnancyData())
          .thenThrow(ServerException(errorMessage: errorMessage));

      // Act
      final result = await dashboardRepository.getPregnancyData();

      // Assert
      expect(result, equals(Left(ServerFailure(errorMessage: errorMessage))));
    });

    // Test case for generic error
    test('should return ServerFailure when generic error occurs', () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      const errorMessage = 'Server Error';
      when(mockDashboardRemoteDataSource.getPregnancyData())
          .thenThrow(errorMessage);

      // Act
      final result = await dashboardRepository.getPregnancyData();

      // Assert
      expect(result, equals(Left(ServerFailure(errorMessage: errorMessage))));
    });
  });

  group('getDidYouKnowInfo', () {
    // Test case for successful retrieval of DidYouKnowEntity
    test('should return DidYouKnowEntity when request is successful', () async {
      // Arrange
      final testData = DidYouKnowEntity(
          category: 'category', trimester: 1, day: 1, text: 'text');
      when(mockDashboardRemoteDataSource.getDidYouKnow())
          .thenAnswer((_) async => testData);

      // Act
      final result = await dashboardRepository.getDidYouKnowInfo();

      // Assert
      expect(result, equals(Right(testData)));
    });

    // Test case for server exception
    test('should return ServerFailure when server exception occurs', () async {
      // Arrange
      const errorMessage = 'Server error';
      when(mockDashboardRemoteDataSource.getDidYouKnow())
          .thenThrow(ServerException(errorMessage: errorMessage));

      // Act
      final result = await dashboardRepository.getDidYouKnowInfo();

      // Assert
      expect(result, equals(Left(ServerFailure(errorMessage: errorMessage))));
    });

    // Test case for generic error
    test('should return ServerFailure when generic error occurs', () async {
      // Arrange
      const errorMessage = 'Server error';

      when(mockDashboardRemoteDataSource.getDidYouKnow())
          .thenThrow(errorMessage);

      // Act
      final result = await dashboardRepository.getDidYouKnowInfo();

      // Assert
      expect(result, equals(Left(ServerFailure(errorMessage: errorMessage))));
    });
  });
  group('getDidYouKnowInfoByDay', () {
    // Test case for successful retrieval of DidYouKnowEntity
    test('should return DidYouKnowEntity when request is successful', () async {
      // Arrange
      const day = 1; // example day
      final testData = DidYouKnowEntity(
          category: 'category', trimester: 1, day: 1, text: 'text');
      when(mockDashboardRemoteDataSource.getDidYouKnowByDay(day))
          .thenAnswer((_) async => testData);

      // Act
      final result = await dashboardRepository.getDidYouKnowInfoByDay(day: day);

      // Assert
      expect(result, equals(Right(testData)));
    });

    // Test case for server exception
    test('should return ServerFailure when server exception occurs', () async {
      // Arrange
      const day = 1; // example day
      const errorMessage = 'Server error';
      when(mockDashboardRemoteDataSource.getDidYouKnowByDay(day))
          .thenThrow(ServerException(errorMessage: errorMessage));

      // Act
      final result = await dashboardRepository.getDidYouKnowInfoByDay(day: day);

      // Assert
      expect(result, equals(Left(ServerFailure(errorMessage: errorMessage))));
    });

    // Test case for generic error
    test('should return ServerFailure when generic error occurs', () async {
      // Arrange
      const day = 1; // example day
      const errorMessage = 'Some generic error';
      when(mockDashboardRemoteDataSource.getDidYouKnowByDay(day))
          .thenThrow(errorMessage);

      // Act
      final result = await dashboardRepository.getDidYouKnowInfoByDay(day: day);

      // Assert
      expect(result, equals(Left(ServerFailure())));
    });
  });
}
