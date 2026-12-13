class PregnancyDataEntity {
  int weekOfPregnancy;
  int trimester;
  int months;
  int remainingDays;
  double progressPercent;
  String smallImageUrl;
  String largeImageUrl;

  PregnancyDataEntity({
    required this.weekOfPregnancy,
    required this.trimester,
    required this.months,
    required this.remainingDays,
    required this.progressPercent,
    required this.smallImageUrl,
    required this.largeImageUrl,
  });
}
