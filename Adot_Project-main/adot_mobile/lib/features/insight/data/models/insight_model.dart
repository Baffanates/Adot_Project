import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';

class InsightModel extends InsightEntity {
  InsightModel({
    required super.id,
    required super.title,
    required super.content,
    required super.topic,
    required super.category,
    required super.stage,
    required super.thumbnailImage,
    super.reviewer,
    super.isSaved,
    super.nextInsights,
    super.isRead,
  });

  factory InsightModel.fromJson(Map<dynamic, dynamic> json,
      {bool? isSavedJson, List<dynamic>? nextInsights, bool? isRead}) {
    Iterable versions = json['versions'].where(
        (version) => version['language'] == UserSimplePrefernce.getLanguage());
    return InsightModel(
        id: json['_id'],
        title: versions.isNotEmpty
            ? versions.first['title']
            : json['versions'][0]['title'],
        content: versions.isNotEmpty
            ? versions.first['content']
            : json['versions'][0]['content'],
        topic: json['topic'],
        category: json['category'],
        stage: json['stage'],
        thumbnailImage: json['thumbnailImage'],
        reviewer: json['reviewer'],
        isSaved: isSavedJson,
        nextInsights: nextInsights
            ?.map<InsightModel>((insight) => InsightModel.fromJson(insight))
            .toList(),
        isRead: isRead ?? json['isRead']);
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'content': content,
      'topic': topic,
      'category': category,
      'stage': stage,
      'thumbnailImage': thumbnailImage,
      'reviewer': reviewer,
      'isSaved': isSaved,
      'isRead': isRead
    };
  }

  // single dummy data
  // With a better name, this could be a useful test fixture.
  
  static final InsightModel testData = InsightModel(
    id: '1',
    title: 'Title',
    content: 'Content',
    topic: 'Topic',
    category: 'Category',
    stage: 1,
    thumbnailImage: 'ThumbnailImage',
    reviewer: 'Reviewer',
    isSaved: false,
    isRead: false,
  );
}
