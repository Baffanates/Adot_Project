part of 'weight_graph_listing_bloc.dart';

@immutable
sealed class WeightGraphListingState {}

final class WeightGraphListingInitial extends WeightGraphListingState {}

final class WeightGraphListingLoadingState extends WeightGraphListingState {}

final class WeightGraphListingSuccessState extends WeightGraphListingState {
  final List<GraphEntity> graphs;

  WeightGraphListingSuccessState(this.graphs);
}

final class WeightGraphListingErrorState extends WeightGraphListingState {
  final String errorMessage;
  WeightGraphListingErrorState({required this.errorMessage});
}
