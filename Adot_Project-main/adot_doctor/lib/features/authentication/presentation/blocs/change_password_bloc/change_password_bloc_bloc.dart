import 'dart:async';

import 'package:adot_doctor/features/authentication/domain/usecases/change_password_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/reset_password_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'change_password_bloc_event.dart';
part 'change_password_bloc_state.dart';

class ChangePasswordBlocBloc
    extends Bloc<ChangePasswordBlocEvent, ChangePasswordBlocState> {
  ChangePasswordUsecase changePasswordUsecase;
  ChangePasswordBlocBloc({required this.changePasswordUsecase})
      : super(ChangePasswordBlocInitial()) {
    on<ChangePasswordEventImplemeted>(changePasswordEventImplemeted);
  }

  FutureOr<void> changePasswordEventImplemeted(
      ChangePasswordEventImplemeted event,
      Emitter<ChangePasswordBlocState> emit) async {
    emit(ChangePasswordBlocLoadingState());
    final result = await changePasswordUsecase(event.param);
    result.fold(
        (l) => emit(ChangePasswordBlocErrorState(errorMessage: l.errorMessage)),
        (r) => emit(ChangePasswordBlocSuccessState()));
  }
}
