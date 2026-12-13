import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/authentication/domain/entities/doctor_entity.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/get_doctor_profile_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_doctor_profile_event.dart';
part 'get_doctor_profile_state.dart';

class GetDoctorProfileBloc
    extends Bloc<GetDoctorProfileEvent, GetDoctorProfileState> {
  final GetDoctorProfileUsecase doctorOnboardingUsecase;
  GetDoctorProfileBloc(this.doctorOnboardingUsecase)
      : super(GetDoctorProfileInitial()) {
    on<GetDoctorProfileBlocEvent>((event, emit) async {
      emit(GetDoctorProfileLoading());

      final result = await doctorOnboardingUsecase(NoParams());

      result.fold(
        (failure) => emit(GetDoctorProfileError(failure.errorMessage)),
        (right) => emit(GetDoctorProfileLoaded(right)),
      );
    });
  }
}
