part of 'change_password_bloc_bloc.dart';

@immutable
sealed class ChangePasswordBlocState {}

final class ChangePasswordBlocInitial extends ChangePasswordBlocState {}

final class ChangePasswordBlocLoadingState extends ChangePasswordBlocState {}

final class ChangePasswordBlocSuccessState extends ChangePasswordBlocState {}

final class ChangePasswordBlocErrorState extends ChangePasswordBlocState {
  final String errorMessage;
  ChangePasswordBlocErrorState({required this.errorMessage});
}
