import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';

// ignore: must_be_immutable
class SugarLevelModel extends SugarLevelEntity {
  SugarLevelModel({
    super.userId,
    required super.unit,
    required super.value,
    super.flag,
    super.min,
    super.max,
    required super.createdAt,
    super.updatedAt,
    super.id,
  });

  factory SugarLevelModel.fromJson(Map<String, dynamic> json) =>
      SugarLevelModel(
        userId: json["userId"],
        unit: json["unit"] ?? 'mg/dl',
        value: json["value"] ?? 90,
        flag: json["flag"],
        min: json["min"],
        max: json["max"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "unit": unit,
        "value": value,
        "flag": flag,
        "min": min,
        "max": max,
        "createdAt": createdAt!.toIso8601String(),
        "updatedAt": updatedAt!.toIso8601String(),
        "_id": id,
      };
}
