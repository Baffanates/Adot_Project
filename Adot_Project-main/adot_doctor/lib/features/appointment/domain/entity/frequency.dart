class AppointmentFrequency {
  static String get none => 'none';
  static String get everyDay => 'Every day';
  static String get every2Days => 'Every 2 days';
  static String get everyWeek => 'Every week';
  static String get every2Weeks => 'Every 2 weeks';
  static String get everyMonth => 'Every month';
  static String get every3Months => 'Every 3 months';
  static String get every6Months => 'Every 6 months';
  static String get everyYear => 'Every year';

  static List<String> get frequencies => [
        none,
        everyDay,
        every2Days,
        everyWeek,
        every2Weeks,
        everyMonth,
        every3Months,
        every6Months,
        everyYear,
      ];
}
