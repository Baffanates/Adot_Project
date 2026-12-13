part of 'new_notification_bloc.dart';

@immutable
sealed class NewNotificationEvent {}

class IncrementNotificationNumber extends NewNotificationEvent {}

class ResetNotificationNumber extends NewNotificationEvent {}

class GetNotificationNumber extends NewNotificationEvent {}
