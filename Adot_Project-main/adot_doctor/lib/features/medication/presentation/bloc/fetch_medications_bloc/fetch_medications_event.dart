part of 'fetch_medications_bloc.dart';

@immutable
sealed class FetchMedicationsEvent {}

class FetchMedicationsBlocEvent extends FetchMedicationsEvent {
  final MedicationGetParams medicationParams;

  FetchMedicationsBlocEvent(this.medicationParams); 
}
