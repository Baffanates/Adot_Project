import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/insight/domain/usecases/mark_as_read_usecase.dart';
import 'package:dartz/dartz.dart';

import 'insight_repository_mock.mocks.dart';

void main() {
  late MarkAsReadUseCase useCase;
  late MockInsightRepository mockRepository;

  setUp(() {
    mockRepository = MockInsightRepository();
    useCase = MarkAsReadUseCase(insightRepository: mockRepository);
  });

  final insightParams = SingleInsightParams(insightId: '123');

  test('should call markAsRead method from the repository', () async {
    // Arrange
    when(mockRepository.markAsRead(insightParms: insightParams))
        .thenAnswer((_) async => Right(null));

    // Act
    final result = await useCase(insightParams);

    // Assert
    expect(result, Right(null));
    verify(mockRepository.markAsRead(insightParms: insightParams));
    verifyNoMoreInteractions(mockRepository);
  });

  test(
      'should return a failure when markAsRead method from the repository throws an exception',
      () async {
    // Arrange
    final failure = ServerFailure(); // Define a failure object
    when(mockRepository.markAsRead(insightParms: insightParams))
        .thenAnswer((_) async => Left(failure));

    // Act
    final result = await useCase(insightParams);

    // Assert
    expect(result, Left(failure));
    verify(mockRepository.markAsRead(insightParms: insightParams));
    verifyNoMoreInteractions(mockRepository);
  });
}
