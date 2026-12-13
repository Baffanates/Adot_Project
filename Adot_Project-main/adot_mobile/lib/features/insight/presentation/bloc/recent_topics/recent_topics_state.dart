part of 'recent_topics_bloc.dart';

@immutable
sealed class RecentTopicsState extends Equatable {}

final class RecentTopicsInitial extends RecentTopicsState {
  @override
  List<Object?> get props => [];
}

final class RecentTopicsLoading extends RecentTopicsState {
  @override
  List<Object?> get props => [];
}

final class RecentTopicsLoaded extends RecentTopicsState {
  List<TopicEntity> topics;
  RecentTopicsLoaded({required this.topics});
  @override
  List<Object?> get props => [topics];
}

final class RecentTopicsLoadingFailed extends RecentTopicsState {
  final String errorMessage;
  RecentTopicsLoadingFailed({required this.errorMessage});
  @override
  List<Object?> get props => [];
}
