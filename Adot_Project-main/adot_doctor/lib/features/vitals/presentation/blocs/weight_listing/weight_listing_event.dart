part of 'weight_listing_bloc.dart';

@immutable
sealed class WeightListingEvent {}

class GetWeightListingEvent extends WeightListingEvent {
  final String patientId;
  GetWeightListingEvent({required this.patientId});
}
