import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/contraction_timer/data/data_sources/contraction_timer_local_data_source.dart';
import 'package:adot_mobile/features/contraction_timer/data/data_sources/contraction_timer_remote_data_source.dart';
import 'package:adot_mobile/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:adot_mobile/features/contraction_timer/data/models/contraction_timer_model.dart';
import 'package:adot_mobile/features/contraction_timer/data/repositories/contraction_timer_repository_impl.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/save_contraction_timer_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dartz/dartz.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'contraction_timer_repository_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<ContractionTimerRemoteDataSource>(),
  MockSpec<ContractionTimerLocalDataSource>(),
  MockSpec<NetworkInfo>(),
])
void main() {
  late ContractionTimerRepositoryImpl repository;
  late MockContractionTimerRemoteDataSource mockRemoteDataSource;
  late MockContractionTimerLocalDataSource mockLocalDataSource;
  late MockNetworkInfo mockNetworkInfo;

  setUp(() {
    mockRemoteDataSource = MockContractionTimerRemoteDataSource();
    mockLocalDataSource = MockContractionTimerLocalDataSource();
    mockNetworkInfo = MockNetworkInfo();
    repository = ContractionTimerRepositoryImpl(
      contractionTimerRemoteDataSource: mockRemoteDataSource,
      contractionTimerLocalDataSource: mockLocalDataSource,
      networkInfo: mockNetworkInfo,
    );
  });

  group('saveContractionTimer', () {
    final contractionTimerParams = ContractionTimerParams(
      contractionTimers: [
        ContractionTimerModel(
            startTime: DateTime.now(), endTime: DateTime.now()),
        ContractionTimerModel(
            startTime: DateTime.now(), endTime: DateTime.now()),
      ],
    );
    final remoteResponse = <ContractionSessionModel>[];

    test('should call saveContractionTimer on remote data source', () async {
      // Arrange
      when(mockRemoteDataSource.saveContractionTimer(any))
          .thenAnswer((_) async => null);
      when(mockRemoteDataSource.getContractionTimers())
          .thenAnswer((_) async => remoteResponse);
      when(mockLocalDataSource.saveContractionTimers(
              contractionSessions: remoteResponse))
          .thenAnswer((_) async => null);

      // Act
      final result =
          await repository.saveContractionTimer(contractionTimerParams);

      // Assert
      verify(mockRemoteDataSource.saveContractionTimer(contractionTimerParams));
    });

    test('should call getContractionTimers on remote data source', () async {
      // Arrange
      when(mockRemoteDataSource.saveContractionTimer(any))
          .thenAnswer((_) async => null);
      when(mockRemoteDataSource.getContractionTimers())
          .thenAnswer((_) async => remoteResponse);
      when(mockLocalDataSource.saveContractionTimers(
              contractionSessions: remoteResponse))
          .thenAnswer((_) async => null);

      // Act
      final result =
          await repository.saveContractionTimer(contractionTimerParams);

      // Assert
      verify(mockRemoteDataSource.getContractionTimers());
    });

    test('should call saveContractionTimers on local data source', () async {
      // Arrange
      when(mockRemoteDataSource.saveContractionTimer(any))
          .thenAnswer((_) async => null);
      when(mockRemoteDataSource.getContractionTimers())
          .thenAnswer((_) async => remoteResponse);
      when(mockLocalDataSource.saveContractionTimers(
              contractionSessions: remoteResponse))
          .thenAnswer((_) async => null);

      // Act
      final result =
          await repository.saveContractionTimer(contractionTimerParams);

      // Assert
      verify(mockLocalDataSource.saveContractionTimers(
          contractionSessions: remoteResponse));
    });

    test('should return Right(null) on successful save', () async {
      // Arrange
      when(mockRemoteDataSource.saveContractionTimer(any))
          .thenAnswer((_) async => null);
      when(mockRemoteDataSource.getContractionTimers())
          .thenAnswer((_) async => remoteResponse);
      when(mockLocalDataSource.saveContractionTimers(
              contractionSessions: remoteResponse))
          .thenAnswer((_) async => null);

      // Act
      final result =
          await repository.saveContractionTimer(contractionTimerParams);

      // Assert
      expect(result, equals(const Right(null)));
    });

    test('should return Left(ServerFailure) on failure', () async {
      // Arrange
      when(mockRemoteDataSource.saveContractionTimer(any))
          .thenThrow(Exception());
      when(mockRemoteDataSource.getContractionTimers())
          .thenAnswer((_) async => remoteResponse);
      when(mockLocalDataSource.saveContractionTimers(
              contractionSessions: remoteResponse))
          .thenAnswer((_) async => null);

      // Act
      final result =
          await repository.saveContractionTimer(contractionTimerParams);

      // Assert
      expect(result, equals(Left(ServerFailure())));
    });
  });

  group('getContractionTimers', () {
    final remoteResponse = <ContractionSessionModel>[];
    final localResponse = <ContractionSessionModel>[];

    test('should check if the device is online', () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.getContractionTimers())
          .thenAnswer((_) async => remoteResponse);
      when(mockLocalDataSource.saveContractionTimers(
              contractionSessions: remoteResponse))
          .thenAnswer((_) async => null);

      // Act
      await repository.getContractionTimers();

      // Assert
      verify(mockNetworkInfo.isConnected);
    });

    test('should return remote data when the device is online', () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.getContractionTimers())
          .thenAnswer((_) async => remoteResponse);
      when(mockLocalDataSource.saveContractionTimers(
              contractionSessions: remoteResponse))
          .thenAnswer((_) async => null);

      // Act
      final result = await repository.getContractionTimers();

      // Assert
      expect(result, equals(Right(remoteResponse)));
    });

    test(
        'should call saveContractionTimers on local data source when the device is online',
        () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.getContractionTimers())
          .thenAnswer((_) async => remoteResponse);
      when(mockLocalDataSource.saveContractionTimers(
              contractionSessions: remoteResponse))
          .thenAnswer((_) async {});

      // Act
      await repository.getContractionTimers();

      // Assert
      verify(mockLocalDataSource.saveContractionTimers(
          contractionSessions: remoteResponse));
    });

    test('should return local data when the device is offline', () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      when(mockLocalDataSource.getContractionTimers())
          .thenAnswer((_) async => localResponse);

      // Act
      final result = await repository.getContractionTimers();

      // Assert
      expect(result, equals(Right(localResponse)));
    });

    test('should return Left(ServerFailure) on failure', () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.getContractionTimers()).thenThrow(Exception());

      // Act
      final result = await repository.getContractionTimers();

      // Assert
      expect(result, equals(Left(ServerFailure())));
    });
  });
}
