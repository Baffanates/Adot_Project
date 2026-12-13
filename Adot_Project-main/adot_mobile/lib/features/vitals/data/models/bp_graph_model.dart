import 'package:adot_mobile/features/vitals/domain/entities/bp_graph_entity.dart';

class BpGraphModel extends BpGraphEntity {
  BpGraphModel({
    super.systolic,
    super.diastolic,
    super.month,
    super.day,
  });

  factory BpGraphModel.fromJson(Map<String, dynamic> json) => BpGraphModel(
        systolic: double.parse(json["systolic"].toString()),
        diastolic: double.parse(json["diastolic"].toString()),
        month: json["month"],
        day: json["day"],
      );

  Map<String, dynamic> toJson() => {
        "systolic": systolic,
        "diastolic": diastolic,
        "month": month,
        "day": day,
      };
}
