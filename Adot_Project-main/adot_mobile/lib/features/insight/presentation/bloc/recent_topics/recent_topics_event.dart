part of 'recent_topics_bloc.dart';

@immutable
sealed class RecentTopicsEvent {}

class LoadRecentTopicsEvent extends RecentTopicsEvent {}
class UpdateRecentTopicsEvent extends RecentTopicsEvent {}
