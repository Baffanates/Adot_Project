part of 'did_you_know_bloc.dart';

@immutable
sealed class DidYouKnowState {}

final class DidYouKnowInitial extends DidYouKnowState {}

final class DidYouKnowLoading extends DidYouKnowState {}

final class DidYouKnowSuccessState extends DidYouKnowState {
  final DidYouKnowEntity didYouKnowEntity;

  DidYouKnowSuccessState(this.didYouKnowEntity);
}

final class DidYouKnowErrorState extends DidYouKnowState {
  final String message;
  DidYouKnowErrorState(this.message);
}
