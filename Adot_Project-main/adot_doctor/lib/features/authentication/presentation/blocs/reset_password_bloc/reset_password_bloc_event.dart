part of 'reset_password_bloc_bloc.dart';

@immutable
sealed class ResetPasswordBlocEvent {}

class ResetPasswordEventImplemeted extends ResetPasswordBlocEvent {
  final String email;
  final String newPassword;

  ResetPasswordEventImplemeted(
      {required this.email, required this.newPassword});
}
