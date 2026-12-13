import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';

class JournalModel extends JournalEntity {
  JournalModel({
    super.id,
    required super.title,
    required super.content,
    super.imageArray,
    super.voice,
    super.voiceUrl,
    super.imageUrl,
    super.userId,
    super.createdAt,
    super.updatedAt,
  });

  factory JournalModel.fromJson(Map<String, dynamic> json) => JournalModel(
        id: json["_id"],
        title: json["title"] ?? '',
        content: json["content"] ?? "",
        imageArray: json["imageArray"] == null
            ? []
            : List<String>.from(json["imageArray"]!.map((x) => x)),
        voice: json["voice"],
        voiceUrl: json["voiceUrl"],
        imageUrl: json["imageUrl"],
        userId: json["userId"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "title": title,
        "content": content,
        "imageArray": imageArray == null
            ? []
            : List<dynamic>.from(imageArray!.map((x) => x)),
        "voice": voice,
        "voiceUrl": voiceUrl,
        "imageUrl": imageUrl,
        "userId": userId,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
