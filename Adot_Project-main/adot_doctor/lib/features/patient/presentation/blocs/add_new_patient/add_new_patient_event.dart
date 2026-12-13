part of 'add_new_patient_bloc.dart';

@immutable
sealed class AddNewPatientEvent {}

class AddNewPatientEventImplemented extends AddNewPatientEvent {
  final AddNewPatientParam param;
  AddNewPatientEventImplemented({required this.param});
}
