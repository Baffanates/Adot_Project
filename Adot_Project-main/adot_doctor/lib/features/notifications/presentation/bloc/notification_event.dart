part of 'notification_bloc.dart';

@immutable
sealed class NotificationEvent {}

class GetNotificationEvent extends NotificationEvent {
  GetNotificationEvent();
}

class DeleteNotificationEvent extends NotificationEvent {
  final String id;
  DeleteNotificationEvent(this.id);
}
