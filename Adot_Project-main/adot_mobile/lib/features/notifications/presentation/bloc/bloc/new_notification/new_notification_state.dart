part of 'new_notification_bloc.dart';

@immutable
sealed class NewNotificationState extends Equatable {}

final class NewNotificationInitial extends NewNotificationState {
  @override
  List<Object> get props => [];
}

class NewNotificationNumberState extends NewNotificationState {
  final int number;

  NewNotificationNumberState(this.number);
  @override
  List<Object> get props => [number];
}
