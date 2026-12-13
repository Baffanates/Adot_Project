part of 'send_otp_bloc_bloc.dart';

@immutable
sealed class SendOtpBlocEvent {}

class SendOtpEventImplemented extends SendOtpBlocEvent {
  final String email;
  SendOtpEventImplemented({required this.email});
}
