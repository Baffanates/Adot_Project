import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:adot_mobile/features/contraction_timer/domain/repositories/contraction_timer_repository.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/get_contraction_timers_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';

import 'save_contraction_timer_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<ContractionTimerRepository>()])
void main() {
  late GetContractionTimersUseCase usecase;
  late MockContractionTimerRepository mockRepository;

  setUp(() {
    mockRepository = MockContractionTimerRepository();
    usecase = GetContractionTimersUseCase(mockRepository);
  });

  final sessionList = <ContractionSessionModel>[];

  test('should get a list of contraction sessions from the repository',
      () async {
    // Arrange
    when(mockRepository.getContractionTimers())
        .thenAnswer((_) async => Right(sessionList));

    // Act
    final result = await usecase(NoParams());

    // Assert
    expect(result, Right(sessionList));
    verify(mockRepository.getContractionTimers());
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return a Failure when fetching contraction sessions fails',
      () async {
    // Arrange
    when(mockRepository.getContractionTimers())
        .thenAnswer((_) async => Left(ServerFailure()));

    // Act
    final result = await usecase(NoParams());

    // Assert
    expect(result, Left(ServerFailure()));
    verify(mockRepository.getContractionTimers());
    verifyNoMoreInteractions(mockRepository);
  });
}
