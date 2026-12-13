import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_category_entity.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_entity.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class QuizRepository {
  Future<Either<Failure, QuizEntity>> getQuiz(QuizParams params);
  Future<Either<Failure, QuizCategoryEntity>> getQuizCategory();
}
