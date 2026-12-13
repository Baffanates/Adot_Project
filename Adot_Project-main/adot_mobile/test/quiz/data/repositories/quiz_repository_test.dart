import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/features/quiz/data/repository/quiz_repository_impl.dart';
import 'package:mockito/annotations.dart';
import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/quiz/data/data_source/quiz_remote_data_source.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_category_model.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_model.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';

import 'quiz_repository_test.mocks.dart';

@GenerateNiceMocks([MockSpec<QuizRemoteDataSource>()])
void main() {
  late QuizRepositoryImpl repository;
  late MockQuizRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockQuizRemoteDataSource();
    repository = QuizRepositoryImpl(quizRemoteDataSource: mockRemoteDataSource);
  });

  group('getQuiz', () {
    final params = QuizParams(topicId: '1');

    test(
        'should return QuizModel when the call to remote data source is successful',
        () async {
      // Arrange
      final mockQuizModel = QuizModel(questions: []);
      when(mockRemoteDataSource.getQuiz(params))
          .thenAnswer((_) async => mockQuizModel);

      // Act
      final result = await repository.getQuiz(params);

      // Assert
      expect(result, Right(mockQuizModel));
      verify(mockRemoteDataSource.getQuiz(params));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test(
        'should return ServerFailure when the call to remote data source is unsuccessful',
        () async {
      // Arrange
      when(mockRemoteDataSource.getQuiz(params)).thenThrow(ServerException());

      // Act
      final result = await repository.getQuiz(params);

      // Assert
      expect(result, Left(ServerFailure()));
      verify(mockRemoteDataSource.getQuiz(params));
      verifyNoMoreInteractions(mockRemoteDataSource);
    });
  });

  group('getQuizCategory', () {
    test(
        'should return QuizCategoryModel when the call to remote data source is successful',
        () async {
      // Arrange
      final mockQuizCategoryModel = QuizCategoryModel(id: 'id', title: 'title');
      when(mockRemoteDataSource.getQuizCategory())
          .thenAnswer((_) async => mockQuizCategoryModel);

      // Act
      final result = await repository.getQuizCategory();

      // Assert
      expect(result, Right(mockQuizCategoryModel));
      verify(mockRemoteDataSource.getQuizCategory());
      verifyNoMoreInteractions(mockRemoteDataSource);
    });

    test(
        'should return ServerFailure when the call to remote data source is unsuccessful',
        () async {
      // Arrange
      when(mockRemoteDataSource.getQuizCategory()).thenThrow(ServerException());

      // Act
      final result = await repository.getQuizCategory();

      // Assert
      expect(result, Left(ServerFailure()));
      verify(mockRemoteDataSource.getQuizCategory());
      verifyNoMoreInteractions(mockRemoteDataSource);
    });
  });
}
