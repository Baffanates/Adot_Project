import 'dart:async';

import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/delete_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/edit_appointment_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'appointment_bloc_event.dart';
part 'appointment_bloc_state.dart';

class AppointmentBloc extends Bloc<AppointmentBlocEvent, AppointmentBlocState> {
  AddAppointmentUsecase addAppointmentUsecase;
  EditAppointmentUsecase editAppointmentUsecase;
  DeleteAppointmentUsecase deleteAppointmentUsecase;

  AppointmentBloc(
    this.addAppointmentUsecase,
    this.editAppointmentUsecase,
    this.deleteAppointmentUsecase,
  ) : super(AppointmentBlocInitial()) {
    on<AddAppointmentBlocEvent>(addAppointmentEvent);
    on<EditAppointmentBlocEvent>(editAppointmentEvent);
    on<DeleteAppointmentBlocEvent>(deleteAppointmentEvent);
  }

  FutureOr<void> addAppointmentEvent(
      AddAppointmentBlocEvent event, Emitter<AppointmentBlocState> emit) async {
    emit(AppointmentBlocLoading());

    final result = await addAppointmentUsecase.call(event.params);
    print(result);
    result.fold((l) => emit(AppointmentBlocError(l)),
        (r) => emit(AppointmentBlocSuccess()));
  }

  FutureOr<void> editAppointmentEvent(EditAppointmentBlocEvent event,
      Emitter<AppointmentBlocState> emit) async {
    emit(AppointmentBlocLoading());

    final result = await editAppointmentUsecase.call(event.params);
    result.fold((l) => emit(AppointmentBlocError(l)),
        (r) => emit(AppointmentBlocSuccess()));
  }

  FutureOr<void> deleteAppointmentEvent(DeleteAppointmentBlocEvent event,
      Emitter<AppointmentBlocState> emit) async {
    emit(AppointmentBlocLoading());

    final result = await deleteAppointmentUsecase.call(event.params);
    result.fold((l) => emit(AppointmentBlocError(l)),
        (r) => emit(AppointmentBlocSuccess()));
  }
}
