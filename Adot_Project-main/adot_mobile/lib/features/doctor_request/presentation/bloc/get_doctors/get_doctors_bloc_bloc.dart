import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/doctor_request/data/model/doctor_model.dart';
import 'package:adot_mobile/features/doctor_request/domain/entity/doctor_entity.dart';
import 'package:adot_mobile/features/doctor_request/domain/usecase/get_doctors_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_doctors_bloc_event.dart';
part 'get_doctors_bloc_state.dart';

class GetDoctorsBlocBloc
    extends Bloc<GetDoctorsBlocEvent, GetDoctorsBlocState> {
  GetDoctorsUsecase getDoctorsUsecase;
  GetDoctorsBlocBloc(this.getDoctorsUsecase) : super(GetDoctorsBlocInitial()) {
    on<GetDoctorsEvent>((event, emit) async {
      emit(GetDoctorsBlocLoading());
      final response = await getDoctorsUsecase(NoParams());

      response.fold((failure) {
        emit(GetDoctorsBlocError(failure.errorMessage));
      }, (doctors) {
        emit(GetDoctorsBlocLoaded(doctors));
      });
    });
  }
}
