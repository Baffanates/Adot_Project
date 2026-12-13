import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_entity.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'quiz_repository_mock.mocks.dart';

void main() {
  late GetQuizUsecase usecase;
  late MockQuizRepository mockQuizRepository;

  setUp(() {
    mockQuizRepository = MockQuizRepository();
    usecase = GetQuizUsecase(mockQuizRepository);
  });

  final tTopicId = 'topic_id';

  test('should get quiz from the repository', () async {
    // Arrange
    final params = QuizParams(topicId: tTopicId);
    final tQuizEntity =  QuizEntity(questions: []);
    when(mockQuizRepository.getQuiz(params))
        .thenAnswer((_) async => Right(tQuizEntity));

    // Act
    final result = await usecase(params);

    // Assert
    expect(result, Right(tQuizEntity));
    verify(mockQuizRepository.getQuiz(params));
    verifyNoMoreInteractions(mockQuizRepository);
  });

  test('should return failure when getting quiz fails', () async {
    // Arrange
    final params = QuizParams(topicId: tTopicId);
    final tFailure = ServerFailure();
    when(mockQuizRepository.getQuiz(params))
        .thenAnswer((_) async => Left(tFailure));

    // Act
    final result = await usecase(params);

    // Assert
    expect(result, Left(tFailure));
    verify(mockQuizRepository.getQuiz(params));
    verifyNoMoreInteractions(mockQuizRepository);
  });
}
