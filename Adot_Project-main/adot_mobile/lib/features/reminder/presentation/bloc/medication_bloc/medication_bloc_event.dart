part of 'medication_bloc.dart';

@immutable
sealed class MedicationBlocEvent {}

class AddMedicationBlocEvent extends MedicationBlocEvent {
  MedicationParams params;

  AddMedicationBlocEvent(this.params);
}

class EditMedicationBlocEvent extends MedicationBlocEvent {
  MedicationParams params;

  EditMedicationBlocEvent(this.params);
}

class DeleteMedicationBlocEvent extends MedicationBlocEvent {
  DeleteMedicationParam params;

  DeleteMedicationBlocEvent(this.params);
}
