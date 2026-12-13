import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_timer_entity.dart';
import 'package:adot_mobile/features/contraction_timer/domain/repositories/contraction_timer_repository.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/save_contraction_timer_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';

import 'save_contraction_timer_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<ContractionTimerRepository>()])
void main() {
  late SaveContractionTimerUseCase usecase;
  late MockContractionTimerRepository mockRepository;

  setUp(() {
    mockRepository = MockContractionTimerRepository();
    usecase = SaveContractionTimerUseCase(
      contractionTimerRepository: mockRepository,
    );
  });

  final params = ContractionTimerParams(
    contractionTimers: <ContractionTimerEntity>[],
  );

  test('should save the contraction timer using the repository', () async {
    // Arrange
    when(mockRepository.saveContractionTimer(params))
        .thenAnswer((_) async => Right(null));

    // Act
    final result = await usecase(params);

    // Assert
    expect(result, Right(null));
    verify(mockRepository.saveContractionTimer(params));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return a Failure when saving the contraction timer fails',
      () async {
    // Arrange
    when(mockRepository.saveContractionTimer(params))
        .thenAnswer((_) async => Left(ServerFailure()));

    // Act
    final result = await usecase(params);

    // Assert
    expect(result, Left(ServerFailure()));
    verify(mockRepository.saveContractionTimer(params));
    verifyNoMoreInteractions(mockRepository);
  });
}
