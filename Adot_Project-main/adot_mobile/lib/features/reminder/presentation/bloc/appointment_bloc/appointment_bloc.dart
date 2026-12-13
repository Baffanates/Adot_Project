import 'dart:async';

import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/delete_appointment_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/edit_appointment_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/update_checklist_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'appointment_bloc_event.dart';
part 'appointment_bloc_state.dart';

class AppointmentBloc extends Bloc<AppointmentBlocEvent, AppointmentBlocState> {
  AddAppointmentUsecase addAppointmentUsecase;
  EditAppointmentUsecase editAppointmentUsecase;
  DeleteAppointmentUsecase deleteAppointmentUsecase;
  UpdateChecklistUsecase checklistUsecase;

  AppointmentBloc(
    this.addAppointmentUsecase,
    this.editAppointmentUsecase,
    this.deleteAppointmentUsecase,
    this.checklistUsecase,
  ) : super(AppointmentBlocInitial()) {
    on<AddAppointmentBlocEvent>(addAppointmentEvent);
    on<EditAppointmentBlocEvent>(editAppointmentEvent);
    on<DeleteAppointmentBlocEvent>(deleteAppointmentEvent);
    on<UpdateChecklistBlocEvent>(updateChecklistEvent);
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

  FutureOr<void> updateChecklistEvent(UpdateChecklistBlocEvent event,
      Emitter<AppointmentBlocState> emit) async {
    final result = await checklistUsecase.call(event.params);
    result.fold((l) => emit(AppointmentBlocError(l)),
        (r) => emit(AppointmentBlocSuccess()));
  }
}
