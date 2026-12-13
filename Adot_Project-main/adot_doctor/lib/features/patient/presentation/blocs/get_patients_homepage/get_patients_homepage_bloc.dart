import 'package:adot_doctor/features/patient/domain/entities/patients_list_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_patients_homepage_event.dart';
part 'get_patients_homepage_state.dart';

class GetPatientsHomePageBloc extends Bloc<GetPatientsHomePageEvent, GetPatientsHomePageState> {
  GetPatientsUseCase getPatientsUsecase;
  GetPatientsHomePageBloc(this.getPatientsUsecase) : super(GetPatientsHomePageInitial()) {
    on<GetPatientsHomePageBlocEvent>(_getPatientsHomePage);
  }

  Future<void> _getPatientsHomePage(GetPatientsHomePageBlocEvent event, Emitter<GetPatientsHomePageState> emit) async{
    emit(GetPatientsHomePageLoading());
    final result = await getPatientsUsecase(event.param);
    result.fold((l) => emit(GetPatientsHomePageFailed(l.errorMessage)),
        (r) => emit(GetPatientsHomePageLoaded(r)));
  }


}
