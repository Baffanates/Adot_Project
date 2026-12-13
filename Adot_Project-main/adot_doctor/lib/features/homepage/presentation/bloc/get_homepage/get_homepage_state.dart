part of 'get_homepage_bloc.dart';

@immutable
sealed class GetHomepageState {}

final class GetHomepageInitial extends GetHomepageState {}

final class GetHomepageLoading extends GetHomepageState {}

final class GetHomepageLoaded extends GetHomepageState {
  final HomepageEntity homepageModel;

  GetHomepageLoaded(this.homepageModel);
}

final class GetHomepageError extends GetHomepageState {
  final String message;

  GetHomepageError(this.message);
}
