part of 'medication_bloc.dart';

@immutable
sealed class MedicationBlocState {}

final class MedicationBlocInitial extends MedicationBlocState {}

final class MedicationBlocLoading extends MedicationBlocState {}

final class MedicationBlocSuccess extends MedicationBlocState {}

final class MedicationBlocError extends MedicationBlocState {
  final Failure failure;

  MedicationBlocError(this.failure);
}
