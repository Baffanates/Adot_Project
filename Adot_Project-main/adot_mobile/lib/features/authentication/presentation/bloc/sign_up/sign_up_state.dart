part of 'sign_up_bloc.dart';

enum SignUpStatus {
  loading,
  loaded,
  error,
}

abstract class SignUpFormState extends Equatable {
  const SignUpFormState();

  @override
  List<Object> get props => [];
}

class SignupInitial extends SignUpFormState {}

class SignupLoading extends SignUpFormState {}

class SignupLoaded extends SignUpFormState {}

class SignupFailed extends SignUpFormState {
  final String errorMessage;
  const SignupFailed({
    required this.errorMessage,
  });
}

class UserAlreadyRegistered extends SignUpFormState {
  final String errorMessage;
  const UserAlreadyRegistered({
    required this.errorMessage,
  });
}
