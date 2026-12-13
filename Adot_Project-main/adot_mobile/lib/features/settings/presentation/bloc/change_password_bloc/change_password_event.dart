part of 'change_password_bloc.dart';

@immutable
sealed class ChangePasswordEvent {}

class ChangePassword extends ChangePasswordEvent {
  final ChangePasswordParams params;

  ChangePassword(this.params);
}
