import 'dart:async';

import 'package:adot_doctor/features/vitals/domain/entity/bp_graph_entity.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_Bp_graph_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'blood_pressure_graph_event.dart';
part 'blood_pressure_graph_state.dart';

class BloodPressureGraphBloc
    extends Bloc<BloodPressureGraphEvent, BloodPressureGraphState> {
  final GetBpGraphUsecase getBpGraphUsecase;
  BloodPressureGraphBloc(this.getBpGraphUsecase)
      : super(BloodPressureGraphInitial()) {
    on<GetBloodPressureGraphEvent>(getBloodPressureGraphEvent);
  }

  FutureOr<void> getBloodPressureGraphEvent(GetBloodPressureGraphEvent event,
      Emitter<BloodPressureGraphState> emit) async {
    emit(BloodPressureGraphLoading());
    final result = await getBpGraphUsecase.call(GetBpGraphParam(
        patientId: event.patientId, month: event.month, year: event.year));

    result.fold((l) => emit(BloodPressureGraphErrorState(l.errorMessage)),
        (r) => emit(BloodPressureGraphSuccessState(r)));
  }
}
