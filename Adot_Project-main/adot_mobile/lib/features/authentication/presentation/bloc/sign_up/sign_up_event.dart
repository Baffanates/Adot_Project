part of 'sign_up_bloc.dart';

abstract class SignUpFormEvent extends Equatable {
  const SignUpFormEvent();

  @override
  List<Object> get props => [];
}

class SignUpEvent extends SignUpFormEvent {
  SignUpParams signUpParams;

  SignUpEvent({
    required this.signUpParams,
  });

  @override
  List<Object> get props => [
        signUpParams,
      ];
}
