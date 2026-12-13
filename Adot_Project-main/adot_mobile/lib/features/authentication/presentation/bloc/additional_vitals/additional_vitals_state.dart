part of 'additional_vitals_bloc.dart';

abstract class AdditionalVitalsFormState extends Equatable {
  const AdditionalVitalsFormState();
}

class AdditionalVitalsInitial extends AdditionalVitalsFormState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AdditionalVitalsLoading extends AdditionalVitalsFormState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AdditionalVitalsSuccess extends AdditionalVitalsFormState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AdditionalVitalsFailed extends AdditionalVitalsFormState {
  String errorMessage;
  AdditionalVitalsFailed({required this.errorMessage});

  @override
  // TODO: implement props
  List<Object?> get props => [errorMessage];
}
