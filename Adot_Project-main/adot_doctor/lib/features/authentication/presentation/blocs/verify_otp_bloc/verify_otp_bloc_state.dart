part of 'verify_otp_bloc_bloc.dart';

@immutable
sealed class VerifyOtpBlocState {}

final class VerifyOtpBlocInitial extends VerifyOtpBlocState {}

final class VerifyOtpBlocLoadingState extends VerifyOtpBlocState {}

final class VerifyOtpBlocSuccessState extends VerifyOtpBlocState {}

final class VerifyOtpBlocErrorState extends VerifyOtpBlocState {
  final String errorMessage;
  VerifyOtpBlocErrorState({required this.errorMessage});
}
