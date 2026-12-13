part of 'weight_graph_listing_bloc.dart';

@immutable
sealed class WeightGraphListingEvent {}

class GetWeightGraphListingEvent extends WeightGraphListingEvent {
  final String patientId;
  final int month;
  final int year;

  GetWeightGraphListingEvent({
    required this.patientId,
    required this.month,
    required this.year,
  });
}
