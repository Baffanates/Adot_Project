part of 'feedback_bloc.dart';

@immutable
sealed class FeedbackEvent {}

class AddFeedbackEvent extends FeedbackEvent {
  final FeedbackParam feedback;

  AddFeedbackEvent(this.feedback);
}
