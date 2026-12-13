import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/data/models/category_model.dart';
import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_all_categories_usecase.dart';
import 'package:dartz/dartz.dart';

import 'insight_repository_mock.mocks.dart';

void main() {
  late GetAllCategoriesUseCase useCase;
  late MockInsightRepository mockRepository;

  setUp(() {
    mockRepository = MockInsightRepository();
    useCase = GetAllCategoriesUseCase(insightRepository: mockRepository);
  });

  final categories = <CategoryModel>[]; // Mocked list of categories

  test('should get a list of category entities from the repository', () async {
    // Arrange
    when(mockRepository.getAllCategories())
        .thenAnswer((_) async => Right(categories));

    // Act
    final result = await useCase(NoParams());

    // Assert
    expect(result, Right(categories));
    verify(mockRepository.getAllCategories());
    verifyNoMoreInteractions(mockRepository);
  });
}
