part of 'quiz_bloc.dart';

@immutable
sealed class QuizState {}

final class QuizInitial extends QuizState {}

final class QuizLoading extends QuizState {}

final class QuizLoaded extends QuizState {
  final QuizEntity quiz;

  QuizLoaded({required this.quiz});
}

final class QuizLoadingFailed extends QuizState {}
