import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_category_entity.dart';
import 'package:adot_mobile/features/quiz/domain/repository/quiz_repository.dart';
import 'package:dartz/dartz.dart';

class GetQuizCategoryUsecase implements UseCase<QuizCategoryEntity, NoParams> {
  QuizRepository quizRepository;

  GetQuizCategoryUsecase(this.quizRepository);

  @override
  Future<Either<Failure, QuizCategoryEntity>> call(NoParams params) {
    return quizRepository.getQuizCategory();
  }
}
