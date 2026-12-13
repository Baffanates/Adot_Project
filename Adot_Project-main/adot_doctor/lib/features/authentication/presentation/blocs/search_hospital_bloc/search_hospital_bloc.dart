import 'package:adot_doctor/features/authentication/domain/entities/hospital_entity.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/search_hospital_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'search_hospital_event.dart';
part 'search_hospital_state.dart';

class SearchHospitalBloc
    extends Bloc<SearchHospitalEvent, SearchHospitalState> {
  SearchHospitalUsecase searchHospitalUsecase;
  SearchHospitalBloc(this.searchHospitalUsecase)
      : super(SearchHospitalInitial()) {
    on<SearchHospitalInitialEvent>(_searchHospital);
  }

  void _searchHospital(SearchHospitalInitialEvent event,
      Emitter<SearchHospitalState> emit) async {
    emit(SearchHospitalLoading());

    final result = await searchHospitalUsecase(event.params);

    result.fold(
      (failure) => emit(SearchHospitalFailure(failure.errorMessage)),
      (hospitals) => emit(SearchHospitalSuccess(hospitals)),
    );
  }
}
