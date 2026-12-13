part of 'verify_otp_bloc.dart';

@immutable
sealed class VerifyOtpState extends Equatable {}

final class VerifyOtpInitial extends VerifyOtpState {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

class VerifyOtpLoadingState extends VerifyOtpState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class VerifyOtpLoadedState extends VerifyOtpState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class VerifyOtpErrorState extends VerifyOtpState {
  String errorMessage;
  VerifyOtpErrorState({
    required this.errorMessage,
  });
  @override
  // TODO: implement props
  List<Object?> get props => [errorMessage];
}

class ResendOtpSuccessState extends VerifyOtpState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
