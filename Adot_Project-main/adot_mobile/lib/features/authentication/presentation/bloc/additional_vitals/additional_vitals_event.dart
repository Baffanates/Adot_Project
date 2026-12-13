part of 'additional_vitals_bloc.dart';

abstract class AdditionalVitalsFormEvent {
  const AdditionalVitalsFormEvent();
}

class AdditionalVitalsEvent extends AdditionalVitalsFormEvent {
  AdditionalVitalsParams additionalVitalsParams;

  AdditionalVitalsEvent({
    required this.additionalVitalsParams,
  });
}
