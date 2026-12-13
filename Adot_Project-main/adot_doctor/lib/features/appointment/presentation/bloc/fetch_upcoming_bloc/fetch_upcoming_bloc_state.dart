part of 'fetch_upcoming_bloc_bloc.dart';

@immutable
sealed class FetchUpcomingBlocState {}

final class FetchUpcomingBlocInitial extends FetchUpcomingBlocState {}

final class FetchUpcomingBlocLoading extends FetchUpcomingBlocState {}

final class FetchUpcomingBlocSuccess extends FetchUpcomingBlocState {
  final AppointmentEntity entity;

  FetchUpcomingBlocSuccess(this.entity);
}

final class FetchUpcomingBlocFailure extends FetchUpcomingBlocState {}
