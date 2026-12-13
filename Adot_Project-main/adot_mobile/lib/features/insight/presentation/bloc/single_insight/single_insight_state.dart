part of 'single_insight_bloc.dart';

@immutable
sealed class SingleInsightState extends Equatable {}

class SingleInsightInitial extends SingleInsightState {
  @override
  List<Object?> get props => [];
}

class SingleInsightLoading extends SingleInsightState {
  @override
  List<Object?> get props => [];
}

@immutable
class SingleInsightLoaded extends SingleInsightState {
  final String id;
  final String title;
  final String content;
  final String topic;
  final String category;
  final int stage;
  final String thumbnailImage;
  final String reviewer;
  final bool isSaved;
  final List<InsightEntity> nextInsights;
  final bool isRead;
  SingleInsightLoaded({
    required this.id,
    required this.title,
    required this.content,
    required this.topic,
    required this.category,
    required this.stage,
    required this.thumbnailImage,
    required this.reviewer,
    required this.isSaved,
    required this.nextInsights,
    required this.isRead,
  });

  SingleInsightLoaded copyWith({
    String? id,
    String? title,
    String? content,
    String? topic,
    String? category,
    int? stage,
    String? thumbnailImage,
    String? reviewer,
    bool? isSaved,
    List<InsightEntity>? nextInsights,
    bool? isRead,
  }) {
    return SingleInsightLoaded(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      topic: topic ?? this.topic,
      category: category ?? this.category,
      stage: stage ?? this.stage,
      thumbnailImage: thumbnailImage ?? this.thumbnailImage,
      reviewer: reviewer ?? this.reviewer,
      isSaved: isSaved ?? this.isSaved,
      nextInsights: nextInsights ?? this.nextInsights,
      isRead: isRead ?? this.isRead,
    );
  }

  @override
  List<Object?> get props => [
        id,
        content,
        isSaved,
        category,
        reviewer,
        thumbnailImage,
        stage,
        topic,
        title,
        nextInsights,
        isRead
      ];
}

class SingleInsightLoadingFailed extends SingleInsightState {
  final String errorMessage;
  SingleInsightLoadingFailed({required this.errorMessage});
  @override
  List<Object?> get props => [];
}

class MarkAsReadSuccessState extends SingleInsightState {
  @override
  List<Object?> get props => [];
}
class MarkAsSavedSuccessState extends SingleInsightState {
  @override
  List<Object?> get props => [];
}
