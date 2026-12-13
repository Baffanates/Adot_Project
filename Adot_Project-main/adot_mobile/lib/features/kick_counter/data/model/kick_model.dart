import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';

class KickModel extends KickEntity {
  const KickModel({
    required super.id,
    required super.count,
    required super.createdAt,
  });

  factory KickModel.fromJson(Map<dynamic, dynamic> json) => KickModel(
        id: json["_id"],
        count: json["count"],
        createdAt: DateTime.parse(json["createdAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "count": count,
        "createdAt": createdAt!.toIso8601String(),
      };
}
