part of 'sugar_level_listing_bloc.dart';

@immutable
sealed class SugarLevelListingEvent {}

class GetSugarLevelListingEvent extends SugarLevelListingEvent {
  final String patientId;

  GetSugarLevelListingEvent({required this.patientId});
}
