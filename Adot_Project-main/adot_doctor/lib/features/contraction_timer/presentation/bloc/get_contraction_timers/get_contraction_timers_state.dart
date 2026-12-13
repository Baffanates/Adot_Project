part of 'get_contraction_timers_bloc.dart';

@immutable
sealed class GetContractionTimersState {}

final class GetContractionTimersInitial extends GetContractionTimersState {}

final class GetContractionTimersLoading extends GetContractionTimersState {}

final class GetContractionTimersLoaded extends GetContractionTimersState {
  List<ContractionSessionEntity> contractionSessions;
  GetContractionTimersLoaded({required this.contractionSessions});
}

final class GetContractionTimersLoadingFailed
    extends GetContractionTimersState {
  String errorMessage;
  GetContractionTimersLoadingFailed({required this.errorMessage});
}
