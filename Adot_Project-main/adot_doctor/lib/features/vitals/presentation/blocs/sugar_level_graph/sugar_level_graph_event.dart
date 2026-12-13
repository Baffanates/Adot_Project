part of 'sugar_level_graph_bloc.dart';

@immutable
sealed class SugarLevelGraphEvent {}

final class GetSugarLevelGraphEvent extends SugarLevelGraphEvent {
  final String patientId;
  final int month;
  final int year;
  GetSugarLevelGraphEvent({
    required this.patientId,
    required this.month,
    required this.year,
  });
}
