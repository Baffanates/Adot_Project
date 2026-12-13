part of 'verify_otp_bloc_bloc.dart';

@immutable
sealed class VerifyOtpBlocEvent {}

class VerifyOtpEventImplemented extends VerifyOtpBlocEvent {
  final String otp;
  final String email;
  VerifyOtpEventImplemented({required this.otp, required this.email});
}
