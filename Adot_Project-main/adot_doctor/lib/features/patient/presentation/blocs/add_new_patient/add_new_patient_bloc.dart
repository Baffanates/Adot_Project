import 'package:adot_doctor/features/patient/domain/usecases/addNewPatientUsecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'add_new_patient_event.dart';
part 'add_new_patient_state.dart';

class AddNewPatientBloc extends Bloc<AddNewPatientEvent, AddNewPatientState> {
  AddNewPatientUsecase addNewPatientUsecase;
  AddNewPatientBloc(this.addNewPatientUsecase) : super(AddNewPatientInitial()) {
    on<AddNewPatientEventImplemented>(addNewPatientHandler);
  }
  Future<void> addNewPatientHandler(AddNewPatientEventImplemented event,
      Emitter<AddNewPatientState> emit) async {
    emit(AddNewPatientLoading());
    final result = await addNewPatientUsecase.call(event.param);
    result.fold((l) => emit(AddNewPatientFailure(l.errorMessage)),
        (r) => emit(AddNewPatientSuccess()));
  }
}
