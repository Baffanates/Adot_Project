import 'dart:async';

import 'package:adot_doctor/features/authentication/domain/usecases/verify_otp_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'verify_otp_bloc_event.dart';
part 'verify_otp_bloc_state.dart';

class VerifyOtpBlocBloc extends Bloc<VerifyOtpBlocEvent, VerifyOtpBlocState> {
  VerifyOtpUsecase verifyOtpUsecase;
  VerifyOtpBlocBloc({required this.verifyOtpUsecase})
      : super(VerifyOtpBlocInitial()) {
    on<VerifyOtpEventImplemented>(verifyOtpEventImplemented);
  }

  FutureOr<void> verifyOtpEventImplemented(
      VerifyOtpEventImplemented event, Emitter<VerifyOtpBlocState> emit) async {
    emit(VerifyOtpBlocLoadingState());
    final result = await verifyOtpUsecase
        .call(VerifyOtpUsecaesParam(email: event.email, otp: event.otp));
    result.fold(
        (l) => emit(VerifyOtpBlocErrorState(errorMessage: l.errorMessage)),
        (r) => emit(VerifyOtpBlocSuccessState()));
  }
}
