part of 'change_password_bloc_bloc.dart';

@immutable
sealed class ChangePasswordBlocEvent {}

class ChangePasswordEventImplemeted extends ChangePasswordBlocEvent {
  final ChangePasswordParam param;

  ChangePasswordEventImplemeted({required this.param});
}
