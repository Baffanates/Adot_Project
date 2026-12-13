import 'dart:async';

import 'package:adot_doctor/features/authentication/domain/usecases/reset_password_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'reset_password_bloc_event.dart';
part 'reset_password_bloc_state.dart';

class ResetPasswordBlocBloc
    extends Bloc<ResetPasswordBlocEvent, ResetPasswordBlocState> {
  ResetPasswordUsecase resetPasswordUsecase;
  ResetPasswordBlocBloc({required this.resetPasswordUsecase})
      : super(ResetPasswordBlocInitial()) {
    on<ResetPasswordEventImplemeted>(resetPasswordEventImplemeted);
  }

  FutureOr<void> resetPasswordEventImplemeted(
      ResetPasswordEventImplemeted event,
      Emitter<ResetPasswordBlocState> emit) async {
    emit(ResetPasswordBlocLoadingState());
    final result = await resetPasswordUsecase.call(
        ResetPasswordParam(email: event.email, password: event.newPassword));
    result.fold(
        (l) => emit(ResetPasswordBlocErrorState(errorMessage: l.errorMessage)),
        (r) => emit(ResetPasswordBlocSuccessState()));
  }
}
