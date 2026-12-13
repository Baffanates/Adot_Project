part of 'todays_insights_bloc.dart';

@immutable
sealed class TodaysInsightsState extends Equatable {}

final class TodaysInsightsInitial extends TodaysInsightsState {
  @override
  List<Object?> get props => [];
}

final class TodaysInsightssLoading extends TodaysInsightsState {
  @override
  List<Object?> get props => [];
}

final class TodaysInsightssLoaded extends TodaysInsightsState {
  List<InsightEntity> insights;
  bool isSearch;
  TodaysInsightssLoaded({
    required this.insights,
    required this.isSearch,
  });
  @override
  List<Object?> get props => [insights];
}

final class TodaysInsightssLoadingFailed extends TodaysInsightsState {
  final String errorMessage;
  TodaysInsightssLoadingFailed({required this.errorMessage});
  @override
  List<Object?> get props => [];
}
