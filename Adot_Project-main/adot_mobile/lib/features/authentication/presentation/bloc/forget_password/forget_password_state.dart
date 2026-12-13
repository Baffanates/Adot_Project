part of 'forget_password_bloc.dart';

@immutable
sealed class ForgetPasswordState extends Equatable {}

final class ForgetPasswordInitial extends ForgetPasswordState {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

final class SendOtpSuccessState extends ForgetPasswordState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class SendOtpFailState extends ForgetPasswordState {
  String errorMessage;
  SendOtpFailState({required this.errorMessage});
  @override
  // TODO: implement props
  List<Object?> get props => [errorMessage];
}

final class SendOtpLoadingState extends ForgetPasswordState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class ContinueToLoginSuccesssState extends ForgetPasswordState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class ContinueToLoginFailState extends ForgetPasswordState {
  String errorMessage;
  ContinueToLoginFailState({required this.errorMessage});
  @override
  // TODO: implement props
  List<Object?> get props => [errorMessage];
}
final class ContinueToLoginLoadingState extends ForgetPasswordState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

