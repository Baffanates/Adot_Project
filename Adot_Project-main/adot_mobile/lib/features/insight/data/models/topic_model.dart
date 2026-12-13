import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/insight/data/models/insight_model.dart';
import 'package:adot_mobile/features/insight/domain/entities/topic_entity.dart';

class TopicModel extends TopicEntity {
  TopicModel({
    required super.id,
    required super.thumbnailImage,
    required super.title,
    required super.description,
    required super.progress,
    super.insights,
    required super.rank,
  });

  factory TopicModel.fromJson(Map<String, dynamic> json) {
    Iterable versions = json['versions'].where(
        (version) => version['language'] == UserSimplePrefernce.getLanguage());

    return TopicModel(
        id: json['_id'],
        thumbnailImage: json['thumbnailImage'],
        title: versions.isNotEmpty
            ? versions.first['title']
            : json['versions'][0]['title'],
        description: versions.isNotEmpty
            ? versions.first['description']
            : json['versions'][0]['description'],
        progress: json['coveragePercentage'] ?? 0,
        rank: json['rank'] ?? 0);
  }

  factory TopicModel.fromJsonForSingleTopic(Map<String, dynamic> json) {
    Iterable versions = json['topic']['versions'].where(
        (version) => version['language'] == UserSimplePrefernce.getLanguage());

    return TopicModel(
        id: json['topic']['_id'],
        thumbnailImage: json['topic']['thumbnailImage'],
        title: versions.isNotEmpty
            ? versions.first['title']
            : json['topic']['versions'][0]['title'],
        description: versions.isNotEmpty
            ? versions.first['description']
            : json['topic']['versions'][0]['description'],
        progress: json['topic']['coveragePercentage'] ?? 0,
        rank: json['topic']['rank'] ?? 0,
        insights: json['insights']
            .map<InsightModel>((insight) => InsightModel.fromJson(insight))
            .toList());
  }
}
