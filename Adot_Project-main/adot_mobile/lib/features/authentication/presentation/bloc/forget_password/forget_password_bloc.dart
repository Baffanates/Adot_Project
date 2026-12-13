import 'dart:async';

import 'package:adot_mobile/features/authentication/domain/usecases/reset_password.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/sendOtpUsecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'forget_password_event.dart';
part 'forget_password_state.dart';

class ForgetPasswordBloc
    extends Bloc<ForgetPasswordEvent, ForgetPasswordState> {
  final SendOtpUsecase _sendOtp;
  final ResetPasswordUsecase _resetPasswordUsecase;
  ForgetPasswordBloc(this._resetPasswordUsecase, this._sendOtp)
      : super(ForgetPasswordInitial()) {
    on<SendOtpButtonEvent>(sendOtpButtonEvent);
    on<ContinueToLoginPageEvent>(continueToLoginPageEvent);
  }

  FutureOr<void> sendOtpButtonEvent(
      SendOtpButtonEvent event, Emitter<ForgetPasswordState> emit) async {
    emit(SendOtpLoadingState());
    final result = await _sendOtp(SendOtpUsecaseParam(
      isByEmail: event.isByEmail,
      phoneNumber: event.phoneNumber!,
      email: event.email!,
    ));
    result.fold((l) => emit(SendOtpFailState(errorMessage: l.errorMessage)),
        (r) => emit(SendOtpSuccessState()));
  }

  FutureOr<void> continueToLoginPageEvent(
      ContinueToLoginPageEvent event, Emitter<ForgetPasswordState> emit) async {
    emit(ContinueToLoginLoadingState());
    final result = await _resetPasswordUsecase(ResetPasswordUsecaseParam(
        password: event.password,
        phoneNumber: event.phoneNumber,
        email: event.email,
        isByEmail: event.isByEmail));
    result.fold(
        (l) => emit(ContinueToLoginFailState(errorMessage: l.errorMessage)),
        (r) => emit(ContinueToLoginSuccesssState()));
  }
}
