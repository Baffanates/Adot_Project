part of 'quiz_bloc.dart';

@immutable
sealed class QuizEvent {}

class GetQuizEvent extends QuizEvent {
  QuizParams params;

  GetQuizEvent({required this.params});
}
