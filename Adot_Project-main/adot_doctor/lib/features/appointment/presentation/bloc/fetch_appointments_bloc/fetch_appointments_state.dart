part of 'fetch_appointments_bloc.dart';

@immutable
sealed class FetchAppointmentsState extends Equatable {}

final class FetchAppointmentsInitial extends FetchAppointmentsState {
  @override
  List<Object?> get props => [];
}

final class FetchAppointmentsSuccess extends FetchAppointmentsState {
  List<AppointmentEntity> events;
  GetAppointmentParams params;
  FetchAppointmentsSuccess(this.events, this.params);
  @override
  List<Object?> get props => [...events];

  // copywith

  FetchAppointmentsSuccess copyWith({
    List<AppointmentEntity>? events,
    GetAppointmentParams? params,
  }) {
    return FetchAppointmentsSuccess(
      events ?? this.events,
      params ?? this.params,
    );
  }
}

final class FetchAppointmentsLoading extends FetchAppointmentsState {
  @override
  List<Object?> get props => [];
}

final class FetchAppointmentsFailure extends FetchAppointmentsState {
  String errorMessage;

  FetchAppointmentsFailure(this.errorMessage);
  @override
  List<Object?> get props => [];
}
