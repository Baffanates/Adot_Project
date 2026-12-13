part of 'quiz_category_bloc.dart';

@immutable
sealed class QuizCategoryEvent {}

final class GetQuizCategoryEvent extends QuizCategoryEvent {}
