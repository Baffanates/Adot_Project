part of 'doctor_onboarding_bloc.dart';

@immutable
sealed class DoctorOnboardingState {}

final class DoctorOnboardingInitial extends DoctorOnboardingState {}

final class DoctorOnboardingLoading extends DoctorOnboardingState {}

final class DoctorOnboardingSuccess extends DoctorOnboardingState {}

final class DoctorOnboardingFailure extends DoctorOnboardingState {
  final String errorMessage;

  DoctorOnboardingFailure(this.errorMessage);
}
