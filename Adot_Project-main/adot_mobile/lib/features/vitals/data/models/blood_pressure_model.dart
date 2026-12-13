import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';

class BloodPressureModel extends BloodPressureEntity {
  BloodPressureModel({
    super.id,
    super.userId,
    required super.unit,
    required super.systolic,
    required super.diastolic,
    required super.createdAt,
    super.updatedAt,
    super.min,
    super.max,
    super.diamax,
    super.diamin,
    super.flag,
    super.sysmax,
    super.sysmin,
  });

  factory BloodPressureModel.fromJson(Map<String, dynamic> json) =>
      BloodPressureModel(
        id: json["_id"],
        userId: json["userId"],
        unit: json["unit"],
        systolic: json["systolic"],
        diastolic: json["diastolic"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        min: json["min"],
        max: json["max"],
        flag: json["flag"],
        sysmin: json["sysmin"],
        sysmax: json["sysmax"],
        diamin: json["diamin"],
        diamax: json["diamax"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "unit": unit,
        "systolic": systolic,
        "diastolic": diastolic,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt!.toIso8601String(),
        "min": min,
        "max": max,
      };
}
