part of 'insights_bloc.dart';

@immutable
sealed class InsightsState extends Equatable {}

final class InsightsInitial extends InsightsState {
  @override
  List<Object?> get props => [];
}

final class InsightsLoading extends InsightsState {
  @override
  List<Object?> get props => [];
}

final class InsightsLoaded extends InsightsState {
  TopicEntity topic;
  InsightsLoaded({
    required this.topic,
  });
  @override
  List<Object?> get props => [
        topic.id,
        topic.title,
        topic.description,
        topic.insights,
        topic.progress
      ];
}

final class InsightsLoadingFailed extends InsightsState {
  final String errorMessage;
  InsightsLoadingFailed({required this.errorMessage});
  @override
  List<Object?> get props => [];
}
