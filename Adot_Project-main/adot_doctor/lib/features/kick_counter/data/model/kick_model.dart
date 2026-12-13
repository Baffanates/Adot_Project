import 'package:adot_doctor/features/kick_counter/domain/entity/kick_entity.dart';

class KickModel extends KickEntity {
  const KickModel({
    required super.id,
    required super.count,
    required super.createdAt,
    required super.flag,
  });

  factory KickModel.fromJson(Map<dynamic, dynamic> json) => KickModel(
        id: json["_id"],
        count: json["count"],
        createdAt: DateTime.parse(
          json["createdAt"],
        ),
        flag: json["flag"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "count": count,
        "createdAt": createdAt!.toIso8601String(),
        "flag": flag,
      };
}
