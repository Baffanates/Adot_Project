import 'package:adot_mobile/features/authentication/domain/usecases/additional_vitals_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'additional_vitals_event.dart';
part 'additional_vitals_state.dart';

class AdditionalVitalsBloc
    extends Bloc<AdditionalVitalsFormEvent, AdditionalVitalsFormState> {
  AdditionalVitalsUseCase additionalVitalsUseCase;
  AdditionalVitalsBloc(this.additionalVitalsUseCase)
      : super(AdditionalVitalsInitial()) {
    on<AdditionalVitalsEvent>(_onSendAdditionalVitals);
  }

  void _onSendAdditionalVitals(AdditionalVitalsEvent event,
      Emitter<AdditionalVitalsFormState> emit) async {
    emit(AdditionalVitalsLoading());

    final response = await additionalVitalsUseCase(
      AdditionalVitalsParams(
        lastMentrualCycle: event.additionalVitalsParams.lastMentrualCycle,
        bloodType: event.additionalVitalsParams.bloodType,
        dueDate: event.additionalVitalsParams.dueDate,
        selectedWeek: event.additionalVitalsParams.selectedWeek,
        isDiabetic: event.additionalVitalsParams.isDiabetic,
        isHypertensive: event.additionalVitalsParams.isHypertensive,
        isHypotensive: event.additionalVitalsParams.isHypotensive,
        birthDate: event.additionalVitalsParams.birthDate,
        numberOfChildren: event.additionalVitalsParams.numberOfChildren,
        firstUltraSoundDate: event.additionalVitalsParams.firstUltraSoundDate,
      ),
    );

    response.fold(
        (l) => emit(AdditionalVitalsFailed(errorMessage: l.errorMessage)),
        (r) => emit(AdditionalVitalsSuccess()));
  }
}
