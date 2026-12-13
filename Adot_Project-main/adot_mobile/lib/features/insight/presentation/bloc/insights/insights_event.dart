part of 'insights_bloc.dart';

@immutable
sealed class InsightsEvent {}

class GetInsightsEvent extends InsightsEvent {
  String topicId;
  GetInsightsEvent({required this.topicId});
}

class ReloadInsightsEvent extends InsightsEvent {
  String topicId;
  ReloadInsightsEvent({required this.topicId});
}

