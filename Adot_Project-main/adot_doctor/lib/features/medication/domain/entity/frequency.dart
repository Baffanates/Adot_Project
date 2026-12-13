class MedicationFrequency {
  static String get none => 'None';
  static String get every4Hours => 'Every 4 hours';
  static String get every6Hours => 'Every 6 hours';
  static String get every8Hours => 'Every 8 hours';
  static String get every12Hours => 'Every 12 hours';
  static String get everyDay => 'Every day';
  static String get every2Days => 'Every 2 days';
  static String get everyWeek => 'Every week';

  static List<String> get frequencies => [
        none,
        every4Hours,
        every6Hours,
        every8Hours,
        every12Hours,
        everyDay,
        every2Days,
        everyWeek,
      ];
}

class AppointmentFrequency {
  static String get none => 'None';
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
