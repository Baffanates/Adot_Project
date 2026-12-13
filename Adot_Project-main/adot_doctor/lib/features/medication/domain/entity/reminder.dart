class AppointmentReminder {
  static String get min10 => '10 mins before';
  static String get min30 => '30 mins before';
  static String get hour1 => '1 hours before';

  static List<String> get reminders {
    return [
      min10,
      min30,
      hour1,
    ];
  }
}

class MedicationReminder {
  static String get min10 => '10 mins before';
  static String get min30 => '30 mins before';
  static String get hour1 => '1 hour before';

  static List<String> get reminders => [
        min10,
        min30,
        hour1,
      ];
}
