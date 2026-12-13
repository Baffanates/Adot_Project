part of 'blood_pressure_graph_bloc.dart';

@immutable
sealed class BloodPressureGraphState {}

final class BloodPressureGraphInitial extends BloodPressureGraphState {}

final class BloodPressureGraphLoading extends BloodPressureGraphState {}

final class BloodPressureGraphSuccessState extends BloodPressureGraphState {
  final List<BpGraphEntity> graph;
  BloodPressureGraphSuccessState(this.graph);
}

final class BloodPressureGraphErrorState extends BloodPressureGraphState {
  final String errorMessage;

  BloodPressureGraphErrorState(this.errorMessage);
}
