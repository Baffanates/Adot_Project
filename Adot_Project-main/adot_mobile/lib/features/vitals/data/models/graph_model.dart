import 'package:adot_mobile/features/vitals/domain/entities/graph_entity.dart';

class GraphModel extends GraphEntity {
  GraphModel({
    required super.day,
    required super.averageValue,
  });

  factory GraphModel.fromJson(Map<String, dynamic> json) => GraphModel(
        day: json["day"],
        averageValue: double.parse(json["averageValue"].toString()),
      );

  Map<String, dynamic> toJson() => {
        "day": day,
        "averageValue": averageValue,
      };
}
