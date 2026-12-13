import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/search_patient_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'search_patient_event.dart';
part 'search_patient_state.dart';

class SearchPatientBloc extends Bloc<SearchPatientEvent, SearchPatientState> {
  final SearchPatientUsecase searchPatientUsecase;
  SearchPatientBloc(this.searchPatientUsecase) : super(SearchPatientInitial()) {
    on<GetSearchedPatientEvent>(getSearchedPatienteventHandler);
  }
  Future<void> getSearchedPatienteventHandler(
      GetSearchedPatientEvent event, Emitter<SearchPatientState> emit) async {
    emit(SearchPatientLoading());
    final result = await searchPatientUsecase
        .call(SearchPatientParam(phoneNumber: event.phoneNumber));
    result.fold((l) => emit(SearchPatientError(l.errorMessage)), (r) {
      emit(SearchPatientSuccess(r));
    });
  }
}
