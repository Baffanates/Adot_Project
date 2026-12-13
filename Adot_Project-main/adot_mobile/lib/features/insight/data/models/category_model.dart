
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/insight/data/models/topic_model.dart';
import 'package:adot_mobile/features/insight/domain/entities/category_entity.dart';

class CategoryModel extends CategoryEntity {
  CategoryModel(
      {super.id,
      super.description,
      required super.topics,
      required super.title,
      required super.rank});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    Iterable versions = json['versions'].where(
        (version) => version['language'] == UserSimplePrefernce.getLanguage());
    print(json['rank']);
    return CategoryModel(
      id: json['_id'],
      description: versions.isNotEmpty
          ? versions.first['desc']
          : json['versions'][0]['desc'],
      title: versions.isNotEmpty
          ? versions.first['title']
          : json['versions'][0]['title'],
      topics: json['topics']
          .map<TopicModel>((category) => TopicModel.fromJson(category))
          .toList(),
      rank: json['rank'],
    );
  }
}
