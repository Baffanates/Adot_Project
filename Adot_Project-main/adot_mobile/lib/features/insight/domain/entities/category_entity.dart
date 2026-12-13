import 'package:adot_mobile/features/insight/domain/entities/topic_entity.dart';

class CategoryEntity {
  String? id;
  String title;
  String? description;
  List<TopicEntity> topics;
  int rank;
  CategoryEntity({
    this.id,
    this.description,
    required this.title,
    required this.topics,
    required this.rank
  });
}
