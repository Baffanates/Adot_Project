part of 'sugar_level_listing_bloc.dart';

@immutable
sealed class SugarLevelListingState {}

final class SugarLevelListingInitial extends SugarLevelListingState {}

final class SugarLevelListingLoadingState extends SugarLevelListingState {}

final class SugarLevelListingSuccessState extends SugarLevelListingState {
  final List<SugarLevelEntity> sugarLevelEntities;

  SugarLevelListingSuccessState(this.sugarLevelEntities);
}

final class SugarLevelListingErrorState extends SugarLevelListingState {
  final String errorMessage;

  SugarLevelListingErrorState(this.errorMessage);
}
