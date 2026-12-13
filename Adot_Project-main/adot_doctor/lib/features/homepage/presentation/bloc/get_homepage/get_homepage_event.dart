part of 'get_homepage_bloc.dart';

@immutable
sealed class GetHomepageEvent {}

final class GetHomepageLoadEvent extends GetHomepageEvent {
  GetHomepageLoadEvent();
}
