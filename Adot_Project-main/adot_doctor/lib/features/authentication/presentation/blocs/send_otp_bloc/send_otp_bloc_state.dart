part of 'send_otp_bloc_bloc.dart';

@immutable
sealed class SendOtpBlocState {}

final class SendOtpBlocInitial extends SendOtpBlocState {}

final class SendOtpBlocLoadingState extends SendOtpBlocState {}

final class SendOtpBlocSuccessState extends SendOtpBlocState {}

final class SendOtpBlocErrorState extends SendOtpBlocState {
  final String errorMessage;

  SendOtpBlocErrorState(this.errorMessage);
}
