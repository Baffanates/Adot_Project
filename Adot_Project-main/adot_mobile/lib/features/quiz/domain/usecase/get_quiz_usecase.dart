import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_entity.dart';
import 'package:adot_mobile/features/quiz/domain/repository/quiz_repository.dart';
import 'package:dartz/dartz.dart';

class GetQuizUsecase implements UseCase<QuizEntity, QuizParams> {
  QuizRepository quizRepository;

  GetQuizUsecase(this.quizRepository);

  @override
  Future<Either<Failure, QuizEntity>> call(QuizParams params) {
    return quizRepository.getQuiz(params);
  }
}

class QuizParams {
  String topicId;
  QuizParams({
    required this.topicId,
  });
}
