import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';

class TopicEntity {
  String id;
  String thumbnailImage;
  String title;
  String description;
  int progress;
  List<InsightEntity>? insights;
  int rank;
  TopicEntity({
    required this.id,
    required this.thumbnailImage,
    required this.title,
    required this.description,
    required this.progress,
    this.insights,
    required this.rank,
  });
}
