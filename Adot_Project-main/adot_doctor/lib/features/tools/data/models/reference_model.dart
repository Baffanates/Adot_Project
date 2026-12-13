import 'package:adot_doctor/features/tools/domain/entities/reference_entity.dart';

class ReferenceModel extends ReferenceEntity {
  ReferenceModel({
    required super.id,
    required super.title,
    required super.description,
    required super.thumbnailImage, required super.document
  });

  factory ReferenceModel.fromJson(Map<String, dynamic> json) {
    return ReferenceModel(
      id: json['_id'],
      title: json['title'],
      description: json['description'],
      thumbnailImage: json['thumbnailImage'],
      document: json['document'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'thumbnailImage': thumbnailImage,
      'document': document,
    };
  }
}
