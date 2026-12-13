part of 'weight_listing_bloc.dart';

@immutable
sealed class WeightListingState {}

final class WeightListingInitial extends WeightListingState {}

final class WeightListingLoadingState extends WeightListingState {}

final class WeightListingSuccessState extends WeightListingState {
  final List<WeightEntity> weightList;
  WeightListingSuccessState({required this.weightList});
}

final class WeightListingErrorState extends WeightListingState {
  final String errorMessage;
  WeightListingErrorState({required this.errorMessage});
}
