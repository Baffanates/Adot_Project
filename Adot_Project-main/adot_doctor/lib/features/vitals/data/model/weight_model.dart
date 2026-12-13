import 'package:adot_doctor/features/vitals/domain/entity/weightEntity.dart';

class WeightModel extends WeightEntity {
  WeightModel({
    super.id,
    super.userId,
    required super.unit,
    required super.valueKg,
    required super.valueLb,
    super.flag,
    super.min,
    super.max,
    super.trimester,
    required super.createdAt,
    super.updatedAt,
  });

  factory WeightModel.fromJson(Map<String, dynamic> json) => WeightModel(
        id: json["_id"],
        userId: json["userId"],
        unit: json["unit"],
        valueKg: double.parse(json["value_kg"].toString()),
        valueLb: double.tryParse(json["value_lb"].toString()) ??
            double.parse((json["value_kg"] * 2.20462262185).toString()),
        flag: json["flag"],
        min: json["min"],
        max: json["max"],
        trimester: json["trimester"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "unit": unit,
        "value_kg": valueKg,
        "value_lb": valueLb,
        "flag": flag,
        "min": min,
        "max": max,
        "trimester": trimester,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt!.toIso8601String(),
      };
}
