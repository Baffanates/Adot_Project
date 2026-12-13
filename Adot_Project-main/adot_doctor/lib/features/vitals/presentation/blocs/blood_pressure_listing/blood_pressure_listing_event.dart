part of 'blood_pressure_listing_bloc.dart';

@immutable
sealed class BloodPressureListingEvent {}

class GetBloodPressureListingEvent extends BloodPressureListingEvent {
  final String patientId;
  GetBloodPressureListingEvent({required this.patientId});
}
