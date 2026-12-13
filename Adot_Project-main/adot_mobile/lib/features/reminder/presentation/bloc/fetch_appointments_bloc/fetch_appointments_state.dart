part of 'fetch_appointments_bloc.dart';

@immutable
sealed class FetchAppointmentsState extends Equatable {}

final class FetchAppointmentsInitial extends FetchAppointmentsState {
  @override
  List<Object?> get props => [];
}

final class FetchAppointmentsSuccess extends FetchAppointmentsState {
  List<AppointmentEntity> events;
  FetchAppointmentsSuccess(this.events);
  @override
  List<Object?> get props => [events];
}

final class FetchAppointmentsLoading extends FetchAppointmentsState {
  @override
  List<Object?> get props => [];
}

final class FetchAppointmentsFailure extends FetchAppointmentsState {
  @override
  List<Object?> get props => [];
}
