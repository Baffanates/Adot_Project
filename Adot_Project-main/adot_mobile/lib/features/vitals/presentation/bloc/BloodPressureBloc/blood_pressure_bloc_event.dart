part of 'blood_pressure_bloc_bloc.dart';

@immutable
sealed class BloodPressureBlocEvent {}

class AddBloodPressureEvent extends BloodPressureBlocEvent {
  final String unit;
  final int systolic;
  final int diastolic;
  final DateTime createdAt;

  AddBloodPressureEvent(
      {required this.createdAt,
      required this.unit,
      required this.systolic,
      required this.diastolic});
}

class EditBloodPressureEvent extends BloodPressureBlocEvent {
  final String unit;
  final int systolic;
  final int diastolic;
  final DateTime updatedAt;
  final String id;
  final DateTime createdAt;

  EditBloodPressureEvent(
      {required this.unit,
      required this.systolic,
      required this.diastolic,
      required this.updatedAt,
      required this.createdAt,
      required this.id});
}

class DeleteBloodPressureEvent extends BloodPressureBlocEvent {
  final String bpId;

  DeleteBloodPressureEvent({required this.bpId});
}
