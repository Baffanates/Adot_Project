import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/insight/domain/entities/category_entity.dart';
import 'package:adot_mobile/features/insight/domain/repositories/insight_repository.dart';
import 'package:dartz/dartz.dart';

class GetAllCategoriesUseCase implements UseCase<List<CategoryEntity>, NoParams> {
  InsightRepository insightRepository;
  GetAllCategoriesUseCase({
    required this.insightRepository,
  });
  @override
  Future<Either<Failure, List<CategoryEntity>>> call(NoParams params) {
    return insightRepository.getAllCategories();
  }
}
