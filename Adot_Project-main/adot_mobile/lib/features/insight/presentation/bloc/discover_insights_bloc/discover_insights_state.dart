part of 'discover_insights_bloc.dart';

@immutable
sealed class DiscoverInsightsBlocState extends Equatable {}

final class DiscoverInsightsBlocInitial extends DiscoverInsightsBlocState {
  @override
  List<Object?> get props => [];
}

// Getting All Categories
final class DiscoverInsightsCategoriesInitial
    extends DiscoverInsightsBlocState {
  @override
  List<Object?> get props => [];
}

final class DiscoverInsightsCategoriesLoaded extends DiscoverInsightsBlocState {
  List<CategoryEntity> categoryEntity;
  DiscoverInsightsCategoriesLoaded({required this.categoryEntity});

  @override
  List<Object?> get props => [categoryEntity];
}

final class DiscoverInsightsCategoriesLoadingFailed
    extends DiscoverInsightsBlocState {
  final String errorMessage;
  DiscoverInsightsCategoriesLoadingFailed({required this.errorMessage});
  @override
  List<Object?> get props => [];
}

final class AllSearchedInsightsLoaded extends DiscoverInsightsBlocState {
  List<InsightEntity> insights;
  AllSearchedInsightsLoaded({required this.insights});
  @override
  List<Object?> get props => [];
}

final class AllSearchedInsightsLoading extends DiscoverInsightsBlocState {
  @override
  List<Object?> get props => [];
}

final class AllSearchedInsightsLoadingFailed extends DiscoverInsightsBlocState {
  final String errorMessage;
  AllSearchedInsightsLoadingFailed({required this.errorMessage});
  @override
  List<Object?> get props => [];
}
