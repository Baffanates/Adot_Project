part of 'fetch_all_appointments_bloc.dart';

@immutable
sealed class FetchAllAppointmentsState extends Equatable {}

final class FetchAllAppointmentsInitial extends FetchAllAppointmentsState {
  @override
  List<Object?> get props => [];
}

final class FetchAllAppointmentsSuccess extends FetchAllAppointmentsState {
  AllAppointmentEntity entity;
  FetchAllAppointmentsSuccess(this.entity);
  @override
  List<Object?> get props => [entity];
}

final class FetchAllAppointmentsLoading extends FetchAllAppointmentsState {
  @override
  List<Object?> get props => [];
}

final class FetchAllAppointmentsFailure extends FetchAllAppointmentsState {
  @override
  List<Object?> get props => [];
}
