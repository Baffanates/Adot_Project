part of 'update_status_bloc_bloc.dart';

@immutable
sealed class UpdateStatusBlocState {}

final class UpdateStatusBlocInitial extends UpdateStatusBlocState {}

final class UpdateStatusBlocLoading extends UpdateStatusBlocState {}

final class UpdateStatusBlocLoaded extends UpdateStatusBlocState {
  final String message;

  UpdateStatusBlocLoaded(this.message);
}

final class UpdateStatusBlocError extends UpdateStatusBlocState {
  final String message;

  UpdateStatusBlocError(this.message);
}
