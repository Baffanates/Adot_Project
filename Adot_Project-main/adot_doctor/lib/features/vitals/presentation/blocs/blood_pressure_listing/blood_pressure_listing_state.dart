part of 'blood_pressure_listing_bloc.dart';

@immutable
sealed class BloodPressureListingState {}

final class BloodPressureListingInitial extends BloodPressureListingState {}

final class BloodPressureListingLoadingState
    extends BloodPressureListingState {}

final class BloodPressureListingSuccessState extends BloodPressureListingState {
  final List<BloodPressureEntity> bloodPressureEntities;

  BloodPressureListingSuccessState({required this.bloodPressureEntities});
}

final class BloodPressureListingErrorState extends BloodPressureListingState {
  final String errorMessage;

  BloodPressureListingErrorState({required this.errorMessage});
}
