part of 'did_you_know_previous_bloc.dart';

@immutable
sealed class DidYouKnowPreviousState {}

final class DidYouKnowPreviousInitial extends DidYouKnowPreviousState {}

final class DidYouKnowPreviousLoading extends DidYouKnowPreviousState {}

final class DidYouKnowPreviousSuccessState extends DidYouKnowPreviousState {
  final DidYouKnowEntity didYouKnowEntity;

  DidYouKnowPreviousSuccessState(this.didYouKnowEntity);
}

final class DidYouKnowPreviousErrorState extends DidYouKnowPreviousState {
  final String message;
  DidYouKnowPreviousErrorState(this.message);
}
