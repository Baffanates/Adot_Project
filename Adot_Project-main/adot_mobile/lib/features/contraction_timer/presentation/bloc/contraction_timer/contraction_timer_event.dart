part of 'contraction_timer_bloc.dart';

@immutable
sealed class ContractionTimerEvent {}
class SaveContractionTimerEvent extends ContractionTimerEvent{
  final List<ContractionTimerEntity> contractionTimers;
    SaveContractionTimerEvent({
    required this.contractionTimers,
  });
}
