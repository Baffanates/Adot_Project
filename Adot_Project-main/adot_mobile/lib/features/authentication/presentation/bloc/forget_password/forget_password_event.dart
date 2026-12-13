part of 'forget_password_bloc.dart';

@immutable
sealed class ForgetPasswordEvent {}

class SendOtpButtonEvent extends ForgetPasswordEvent {
  final String? phoneNumber;
  final String? email;
  final bool isByEmail;
  SendOtpButtonEvent(
      {required this.phoneNumber,
      required this.email,
      required this.isByEmail});
}

class ContinueToLoginPageEvent extends ForgetPasswordEvent {
  final String phoneNumber;
  final String password;
  final String email;
  final bool isByEmail;
  ContinueToLoginPageEvent(
      {required this.phoneNumber,
      required this.password,
      required this.email,
      required this.isByEmail});
}
