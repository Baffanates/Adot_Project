part of 'kick_counter_bloc.dart';

@immutable
sealed class KickCounterState extends Equatable {
  @override
  List<Object> get props => [];
}

final class KickCounterInitial extends KickCounterState {}

final class KickCounterSuccessState extends KickCounterState {
  final KickEntity kickEntities;

  KickCounterSuccessState({required this.kickEntities});
  @override
  List<Object> get props => [kickEntities];
}

final class KickCounterErrorState extends KickCounterState {}

final class KickCounterLoadingstate extends KickCounterState {}
