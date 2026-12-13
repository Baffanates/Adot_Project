part of 'vitals_bloc.dart';

@immutable
sealed class VitalsEvent {}

class AddWeightEvent extends VitalsEvent {
  final String unit;
  final double value;

  final DateTime createdAt;
  AddWeightEvent({
    required this.unit,
    required this.value,
    required this.createdAt,
  });
}

class EditWeightEvent extends VitalsEvent {
  final String unit;
  final double value;
  final String id;
  final DateTime updatedAt;
  final DateTime createdAt;
  EditWeightEvent(
      {required this.updatedAt,
      required this.unit,
      required this.value,
      required this.id,
      required this.createdAt});
}

class DeleteWeightEvent extends VitalsEvent {
  final String id;
  DeleteWeightEvent({required this.id});
}
