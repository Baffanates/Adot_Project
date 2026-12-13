part of 'contraction_timer_bloc.dart';

@immutable
sealed class ContractionTimerState {}

final class ContractionTimerInitial extends ContractionTimerState {}
final class ContractionTimerSaving extends ContractionTimerState {}
final class ContractionTimerSaved extends ContractionTimerState {}
final class ContractionTimerSavingFailed extends ContractionTimerState {}
