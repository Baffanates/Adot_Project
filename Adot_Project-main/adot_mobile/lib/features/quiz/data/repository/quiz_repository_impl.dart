import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/quiz/data/data_source/quiz_remote_data_source.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_category_model.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_model.dart';
import 'package:adot_mobile/features/quiz/domain/repository/quiz_repository.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:dartz/dartz.dart';

class QuizRepositoryImpl implements QuizRepository {
  QuizRemoteDataSource quizRemoteDataSource;

  QuizRepositoryImpl({
    required this.quizRemoteDataSource,
  });
  @override
  Future<Either<Failure, QuizModel>> getQuiz(QuizParams params) async {
    try {
      final response = await quizRemoteDataSource.getQuiz(params);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, QuizCategoryModel>> getQuizCategory() async {
    try {
      final response = await quizRemoteDataSource.getQuizCategory();
      return Right(response);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
