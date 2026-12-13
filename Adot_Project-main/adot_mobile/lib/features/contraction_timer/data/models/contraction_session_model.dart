import 'package:adot_mobile/features/contraction_timer/data/models/contraction_timer_model.dart';
import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_session_entity.dart';

class ContractionSessionModel extends ContractionSessionEntity {
  ContractionSessionModel({
    required super.startTime,
    required super.endTime,
    required super.contractions,
    required super.totalContractions,
    required super.averageDuration,
    required super.averageFrequency,
  });

  factory ContractionSessionModel.fromJson(Map<String, dynamic> json) {
    return ContractionSessionModel(
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      contractions: json['contractions']
          .map<ContractionTimerModel>((e) => ContractionTimerModel.fromJson(e))
          .toList(),
      totalContractions: json['totalContractions'],
      averageDuration: json['averageDuration'].round(),
      averageFrequency: json['averageFrequency'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'contractions': contractions
          .map((e) =>
              ContractionTimerModel(startTime: e.startTime, endTime: e.endTime))
          .toList(),
      'totalContractions': totalContractions,
      'averageDuration': averageDuration,
      'averageFrequency': averageFrequency,
    };
  }
}
