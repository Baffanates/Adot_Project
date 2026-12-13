part of 'saved_insights_bloc.dart';

@immutable
sealed class SavedInisightsEvent {}

class GetSavedInsightsEvent extends SavedInisightsEvent {}

class GetSearchedSavedInsightsEvent extends SavedInisightsEvent {
  String searchQuery;
  GetSearchedSavedInsightsEvent({required this.searchQuery});
}
