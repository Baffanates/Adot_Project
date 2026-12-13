part of 'doctor_onboarding_bloc.dart';

@immutable
sealed class DoctorOnboardingEvent {}

final class DoctorOnboardingInitialEvent extends DoctorOnboardingEvent {
  DoctorOnboardingParams params;

  DoctorOnboardingInitialEvent({required this.params});
}
