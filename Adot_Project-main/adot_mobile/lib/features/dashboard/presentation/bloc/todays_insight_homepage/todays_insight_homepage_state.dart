part of 'todays_insight_homepage_bloc.dart';

@immutable
sealed class TodaysInsightHomepageState extends Equatable {}

final class TodaysInsightHomepageInitial extends TodaysInsightHomepageState {
  @override
  List<Object?> get props => [];
}

final class TodaysInsightHomepageLoading extends TodaysInsightHomepageState {
  @override
  List<Object?> get props => [];
}

final class TodaysInsightHomepageLoaded extends TodaysInsightHomepageState {
  List<InsightEntity> insights;
  TodaysInsightHomepageLoaded({required this.insights});
  @override
  List<Object?> get props => [];
}

final class TodaysInsightHomepageLoadingFailed
    extends TodaysInsightHomepageState {
  @override
  List<Object?> get props => [];
}
