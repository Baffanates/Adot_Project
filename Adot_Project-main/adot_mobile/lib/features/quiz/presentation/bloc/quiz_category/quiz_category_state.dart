part of 'quiz_category_bloc.dart';

@immutable
sealed class QuizCategoryState {}

final class QuizCategoryInitial extends QuizCategoryState {}

final class QuizCategoryLoading extends QuizCategoryState {}

final class QuizCategoryLoaded extends QuizCategoryState {
  final QuizCategoryEntity quizCategoryEntity;

  QuizCategoryLoaded(this.quizCategoryEntity);
}

final class QuizCategoryError extends QuizCategoryState {
  QuizCategoryError();
}
