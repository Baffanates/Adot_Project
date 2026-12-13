part of 'kick_counter_bloc.dart';

@immutable
sealed class KickCounterEvent {}

class KickCounterAddedEvent extends KickCounterEvent {
  final int kickCount;

  KickCounterAddedEvent({required this.kickCount});
}
