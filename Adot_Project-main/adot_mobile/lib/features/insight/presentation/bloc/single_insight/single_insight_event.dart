part of 'single_insight_bloc.dart';

@immutable
sealed class SingleInsightEvent {}

class GetSingleInsightEvent extends SingleInsightEvent {
  String insightId;
  GetSingleInsightEvent({
    required this.insightId,
  });
}

class SaveSingleInsightEvent extends SingleInsightEvent {
  String insightId;
  SaveSingleInsightEvent({
    required this.insightId,
  });
}
class MarkAsReadInsightEvent extends SingleInsightEvent {
  String insightId;
  MarkAsReadInsightEvent({
    required this.insightId,
  });
}
