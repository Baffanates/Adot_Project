import 'dart:async';

import 'package:adot_doctor/features/vitals/domain/entity/blood_pressure_entity.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_blood_pressure_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'blood_pressure_listing_event.dart';
part 'blood_pressure_listing_state.dart';

class BloodPressureListingBloc
    extends Bloc<BloodPressureListingEvent, BloodPressureListingState> {
  final GetBloodPressureListUsecase getBloodPressureListUsecase;

  BloodPressureListingBloc(this.getBloodPressureListUsecase)
      : super(BloodPressureListingInitial()) {
    on<GetBloodPressureListingEvent>(getBloodPressureListingEvent);
  }

  FutureOr<void> getBloodPressureListingEvent(
      GetBloodPressureListingEvent event,
      Emitter<BloodPressureListingState> emit) async {
    emit(BloodPressureListingLoadingState());
    final result = await getBloodPressureListUsecase
        .call(GetBloodPressureParam(patientId: event.patientId));
    result.fold(
        (l) =>
            emit(BloodPressureListingErrorState(errorMessage: l.errorMessage)),
        (r) =>
            emit(BloodPressureListingSuccessState(bloodPressureEntities: r)));
  }
}
