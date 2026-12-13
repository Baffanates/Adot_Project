part of 'verify_otp_bloc.dart';

@immutable
sealed class VerifyOtpEvent {}

class VerifyOtpButtonEvent extends VerifyOtpEvent {
  final String phoneNumber;
  final String otp;
  final String prevPage;
  final bool isByEmail;
  final String email;
  VerifyOtpButtonEvent(
      {required this.phoneNumber,
      required this.otp,
      required this.prevPage,
      required this.isByEmail,
      required this.email});
}

class ResendOtpButtonEvent extends VerifyOtpEvent {
  final String phoneNumber;
  final String email;
  final bool isByEmail;
  ResendOtpButtonEvent(
      {required this.phoneNumber,
      required this.email,
      required this.isByEmail});
}
