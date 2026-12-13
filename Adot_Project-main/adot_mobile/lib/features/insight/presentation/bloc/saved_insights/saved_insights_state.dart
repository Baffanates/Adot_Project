part of 'saved_insights_bloc.dart';

@immutable
sealed class SavedInisightsState extends Equatable {}

final class SavedInisightsInitial extends SavedInisightsState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class SavedInsightsLoading extends SavedInisightsState {
  @override
  List<Object?> get props => [];
}

final class SavedInsightsLoaded extends SavedInisightsState {
  List<InsightEntity> topics;
  bool isSearch;
  SavedInsightsLoaded({required this.topics, required this.isSearch});
  @override
  List<Object?> get props => [topics];
}

final class SavedInsightsLoadingFailed extends SavedInisightsState {
  final String errorMessage;
  SavedInsightsLoadingFailed({required this.errorMessage});
  @override
  List<Object?> get props => [];
}
