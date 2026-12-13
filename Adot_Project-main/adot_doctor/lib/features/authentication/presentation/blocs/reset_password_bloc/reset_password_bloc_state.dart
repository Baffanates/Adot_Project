part of 'reset_password_bloc_bloc.dart';

@immutable
sealed class ResetPasswordBlocState {}

final class ResetPasswordBlocInitial extends ResetPasswordBlocState {}

final class ResetPasswordBlocLoadingState extends ResetPasswordBlocState {}

final class ResetPasswordBlocSuccessState extends ResetPasswordBlocState {}

final class ResetPasswordBlocErrorState extends ResetPasswordBlocState {
  final String errorMessage;
  ResetPasswordBlocErrorState({required this.errorMessage});
}
