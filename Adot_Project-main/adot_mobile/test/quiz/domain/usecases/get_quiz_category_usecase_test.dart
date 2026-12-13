import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_category_entity.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_category_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'quiz_repository_mock.mocks.dart';

void main() {
  late GetQuizCategoryUsecase usecase;
  late MockQuizRepository mockQuizRepository;

  setUp(() {
    mockQuizRepository = MockQuizRepository();
    usecase = GetQuizCategoryUsecase(mockQuizRepository);
  });

  test('should get quiz category from the repository', () async {
    // Arrange
    final tQuizCategoryEntity = QuizCategoryEntity(id: 'id', title: 'title');
    when(mockQuizRepository.getQuizCategory())
        .thenAnswer((_) async => Right(tQuizCategoryEntity));

    // Act
    final result = await usecase(NoParams());

    // Assert
    expect(result, Right(tQuizCategoryEntity));
    verify(mockQuizRepository.getQuizCategory());
    verifyNoMoreInteractions(mockQuizRepository);
  });

  // You can add more test cases for handling different scenarios like failure cases, etc.

  test('should return failure when getting quiz category fails', () async {
    // Arrange
    final tFailure =
        ServerFailure(); // Provide necessary Failure object for testing
    when(mockQuizRepository.getQuizCategory())
        .thenAnswer((_) async => Left(tFailure));

    // Act
    final result = await usecase(NoParams());

    // Assert
    expect(result, Left(tFailure));
    verify(mockQuizRepository.getQuizCategory());
    verifyNoMoreInteractions(mockQuizRepository);
  });
}
