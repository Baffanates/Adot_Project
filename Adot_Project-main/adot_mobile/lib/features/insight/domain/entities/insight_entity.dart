import 'package:equatable/equatable.dart';

class InsightEntity extends Equatable {
  String id;
  String title;
  String content;
  String topic;
  String category;
  int stage;
  String thumbnailImage;
  String? reviewer;
  bool? isSaved;
  List<InsightEntity>? nextInsights;
  bool? isRead;

  InsightEntity({
    required this.id,
    required this.title,
    required this.content,
    required this.topic,
    required this.category,
    required this.stage,
    required this.thumbnailImage,
    this.reviewer,
    this.isSaved,
    this.nextInsights,
    this.isRead,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id];
}
