part of 'blood_pressure_graph_bloc.dart';

@immutable
sealed class BloodPressureGraphEvent {}

class GetBloodPressureGraphEvent extends BloodPressureGraphEvent {
  final int month;
  final int year;
  final String patientId;
  GetBloodPressureGraphEvent(
      {required this.month, required this.year, required this.patientId});
}
