part of 'update_status_bloc_bloc.dart';

@immutable
sealed class UpdateStatusBlocEvent {}

final class UpdateStatusEvent extends UpdateStatusBlocEvent {
  final UpdateStatusParams params;

  UpdateStatusEvent(this.params);
}