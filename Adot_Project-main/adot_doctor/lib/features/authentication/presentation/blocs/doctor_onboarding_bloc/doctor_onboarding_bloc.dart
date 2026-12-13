import 'package:adot_doctor/features/authentication/domain/usecases/doctor_onboarding_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'doctor_onboarding_event.dart';
part 'doctor_onboarding_state.dart';

class DoctorOnboardingBloc
    extends Bloc<DoctorOnboardingEvent, DoctorOnboardingState> {
  final DoctorOnboardingUsecase doctorOnboardingUsecase;
  DoctorOnboardingBloc(this.doctorOnboardingUsecase)
      : super(DoctorOnboardingInitial()) {
    on<DoctorOnboardingInitialEvent>(_onBoardDoctor);
  }

  void _onBoardDoctor(DoctorOnboardingInitialEvent event,
      Emitter<DoctorOnboardingState> emit) async {
    emit(DoctorOnboardingLoading());

    final result = await doctorOnboardingUsecase(event.params);
    print(result);

    result.fold(
      (failure) => emit(DoctorOnboardingFailure(failure.errorMessage)),
      (_) => emit(DoctorOnboardingSuccess()),
    );
  }
}
