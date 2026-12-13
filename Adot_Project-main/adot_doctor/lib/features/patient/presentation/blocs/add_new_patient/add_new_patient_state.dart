part of 'add_new_patient_bloc.dart';

@immutable
sealed class AddNewPatientState {}

final class AddNewPatientInitial extends AddNewPatientState {}

final class AddNewPatientLoading extends AddNewPatientState {}

final class AddNewPatientSuccess extends AddNewPatientState {}

final class AddNewPatientFailure extends AddNewPatientState {
  final String error;

  AddNewPatientFailure(this.error);
}
