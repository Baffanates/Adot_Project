import 'dart:async';

import 'package:adot_mobile/features/authentication/domain/usecases/resendOtp.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/verify_otp.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'verify_otp_event.dart';
part 'verify_otp_state.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOtpState> {
  final ResendOtpUsecase _resendOtp;
  final VerifyOtpUsecase _verifyOtp;
  VerifyOtpBloc(this._resendOtp, this._verifyOtp) : super(VerifyOtpInitial()) {
    on<VerifyOtpButtonEvent>(verifyOtpButtonEvent);
    on<ResendOtpButtonEvent>(resendOtpButtonEvent);
  }

  FutureOr<void> verifyOtpButtonEvent(
      VerifyOtpButtonEvent event, Emitter<VerifyOtpState> emit) async {
    emit(VerifyOtpLoadingState());
    final result = await _verifyOtp(VerifyOtpUsecaseParam(
        otp: event.otp,
        phoneNumber: event.phoneNumber,
        prevPage: event.prevPage,
        email: event.email,
        isByEmail: event.isByEmail));
    result.fold(
        (failure) =>
            emit(VerifyOtpErrorState(errorMessage: failure.errorMessage)),
        (r) => emit(VerifyOtpLoadedState()));
  }

  FutureOr<void> resendOtpButtonEvent(
      ResendOtpButtonEvent event, Emitter<VerifyOtpState> emit) async {
    final result = await _resendOtp(ResendOtpParam(
        phoneNumber: event.phoneNumber,
        email: event.email,
        isByEmail: event.isByEmail));
    result.fold((l) => emit(VerifyOtpErrorState(errorMessage: l.errorMessage)),
        (r) => emit(ResendOtpSuccessState()));
  }
}
