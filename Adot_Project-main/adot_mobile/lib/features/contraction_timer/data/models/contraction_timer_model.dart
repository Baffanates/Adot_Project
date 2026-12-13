import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_timer_entity.dart';

class ContractionTimerModel extends ContractionTimerEntity {
  ContractionTimerModel({
    required super.startTime,
    required super.endTime,
    super.id,
  });

  factory ContractionTimerModel.fromJson(Map<String, dynamic> json) {
    return ContractionTimerModel(
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      id: json['_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
    };
  }

  Map<String, dynamic> toJsonForCache() {
    return {
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      '_id': id,
    };
  }
}
