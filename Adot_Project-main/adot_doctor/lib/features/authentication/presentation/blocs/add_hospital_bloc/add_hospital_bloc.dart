import 'package:adot_doctor/features/authentication/domain/entities/hospital_entity.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/add_hospital_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'add_hospital_event.dart';
part 'add_hospital_state.dart';

class AddHospitalBloc extends Bloc<AddHospitalEvent, AddHospitalState> {
  final AddHospitalUsecase addHospitalUsecase;
  AddHospitalBloc(this.addHospitalUsecase) : super(AddHospitalInitial()) {
    on<AddHospitalInitialEvent>(_addHospital);
  }

  void _addHospital(
      AddHospitalInitialEvent event, Emitter<AddHospitalState> emit) async {
    emit(AddHospitalLoading());

    final result = await addHospitalUsecase(event.params);

    result.fold(
      (failure) => emit(AddHospitalFailure(failure.errorMessage)),
      (hospital) => emit(AddHospitalSuccess(hospital)),
    );
  }
}
