part of 'get_due_date_bloc.dart';

@immutable
sealed class GetDueDateState {}

final class GetDueDateInitial extends GetDueDateState {}

final class GetDueDateLoading extends GetDueDateState {}

final class GetDueDateLoaded extends GetDueDateState {
  DueDateCalculatorEntity dueDateCalculatorEntity;
  GetDueDateLoaded({required this.dueDateCalculatorEntity});
}

final class GetDueDateLoadingFailed extends GetDueDateState {
  String errorMessage;

  GetDueDateLoadingFailed({required this.errorMessage});
}
