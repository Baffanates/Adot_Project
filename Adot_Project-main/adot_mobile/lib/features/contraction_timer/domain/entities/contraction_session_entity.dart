import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_timer_entity.dart';

class ContractionSessionEntity {
  DateTime startTime;
  DateTime endTime;
  List<ContractionTimerEntity> contractions;
  int totalContractions;
  int averageDuration;
  double averageFrequency;

  ContractionSessionEntity({
    required this.startTime,
    required this.endTime,
    required this.contractions,
    required this.totalContractions,
    required this.averageDuration,
    required this.averageFrequency,
  });
}
