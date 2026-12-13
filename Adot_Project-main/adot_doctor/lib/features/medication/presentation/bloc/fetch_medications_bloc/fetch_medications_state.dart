part of 'fetch_medications_bloc.dart';

@immutable
sealed class FetchMedicationsState extends Equatable {}

final class FetchMedicationsInitial extends FetchMedicationsState {
  @override
  List<Object?> get props => [];
}

final class FetchMedicationsSuccess extends FetchMedicationsState {
  List<MedicationEntity> events;
  FetchMedicationsSuccess(this.events);
  @override
  List<Object?> get props => [events];
}

final class FetchMedicationsLoading extends FetchMedicationsState {
  @override
  List<Object?> get props => [];
}

final class FetchMedicationsFailure extends FetchMedicationsState {
  String error;
  FetchMedicationsFailure(this.error);
  @override
  List<Object?> get props => [];
}
