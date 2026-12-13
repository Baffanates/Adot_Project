part of 'did_you_know_previous_bloc.dart';

@immutable
sealed class DidYouKnowPreviousEvent {}

class DidYouKnowEventByDay extends DidYouKnowPreviousEvent {
  final int day;
  DidYouKnowEventByDay(this.day);
}

class DidYouKnowEventByCurrentDay extends DidYouKnowPreviousEvent {}
