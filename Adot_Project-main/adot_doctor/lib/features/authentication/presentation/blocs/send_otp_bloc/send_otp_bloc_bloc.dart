import 'dart:async';

import 'package:adot_doctor/features/authentication/domain/usecases/send_otp_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'send_otp_bloc_event.dart';
part 'send_otp_bloc_state.dart';

class SendOtpBlocBloc extends Bloc<SendOtpBlocEvent, SendOtpBlocState> {
  final SendOtpUsecase sendOtpUsecase;
  SendOtpBlocBloc({required this.sendOtpUsecase})
      : super(SendOtpBlocInitial()) {
    on<SendOtpEventImplemented>(sendOtpEventImplemented);
  }

  FutureOr<void> sendOtpEventImplemented(
      SendOtpEventImplemented event, Emitter<SendOtpBlocState> emit) async {
    emit(SendOtpBlocLoadingState());
    final result = await sendOtpUsecase.call(SendOtpParam(email: event.email));
    result.fold((l) => emit(SendOtpBlocErrorState(l.errorMessage)),
        (r) => emit(SendOtpBlocSuccessState()));
  }
}
