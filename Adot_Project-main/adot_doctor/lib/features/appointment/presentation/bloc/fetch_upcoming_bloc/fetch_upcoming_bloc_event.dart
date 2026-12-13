part of 'fetch_upcoming_bloc_bloc.dart';

@immutable
sealed class FetchUpcomingBlocEvent {}

class FetchUpcomingBloc extends FetchUpcomingBlocEvent {
  final GetUpcomingAppointmentParams params;

  FetchUpcomingBloc(this.params);
}
