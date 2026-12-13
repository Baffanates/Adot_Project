class ContractionTimerEntity {
  String? id;
  DateTime startTime;
  DateTime endTime;
  ContractionTimerEntity({
    required this.startTime,
    required this.endTime,
    this.id,
  });
}
