part of 'appointment_bloc.dart';

@immutable
sealed class AppointmentBlocEvent {}

class AddAppointmentBlocEvent extends AppointmentBlocEvent {
  AppointmentParams params;

  AddAppointmentBlocEvent(this.params);
}

class EditAppointmentBlocEvent extends AppointmentBlocEvent {
  AppointmentParams params;

  EditAppointmentBlocEvent(this.params);
}

class DeleteAppointmentBlocEvent extends AppointmentBlocEvent {
  DeleteAppointmentParam params;

  DeleteAppointmentBlocEvent(this.params);
}

class UpdateChecklistBlocEvent extends AppointmentBlocEvent {
  CheckListParams params;

  UpdateChecklistBlocEvent(this.params);
}