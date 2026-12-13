import 'package:easy_localization/easy_localization.dart';

class AppointmentReminder {
  static String get min10 => '10_min_before'.tr();
  static String get min30 => '30_min_before'.tr();
  static String get hour1 => '1_hour_before'.tr();

  static getEnglishMapping(String value) {
    Map<String, String> pairs = {
      "10 ደቂቃ": '10 mins before',
      "30 ደቂቃ": '30 mins before',
      "1 ሰዐት": '1 hour before',
    };

    return pairs[value] ?? value;
  }

  static getAmharicMapping(String value) {
    Map<String, String> pairs = {
      '10 mins before': "10 ደቂቃ",
      '30 mins before': "30 ደቂቃ",
      '1 hour before': "1 ሰዐት",
    };
    return pairs[value] ?? value;
  }

  static List<String> get reminders {
    return [
      min10,
      min30,
      hour1,
    ];
  }
}

class MedicationReminder {
  static String get min10 => '10_min_before'.tr();
  static String get min30 => '30_min_before'.tr();
  static String get hour1 => '1_hour_before'.tr();

  static getEnglishMapping(String value) {
    Map<String, String> pairs = {
      "10 ደቂቃ": '10 mins before',
      "30 ደቂቃ": '30 mins before',
      "1 ሰዐት": '1 hour before',
    };

    return pairs[value] ?? value;
  }

  static getAmharicMapping(String value) {
    Map<String, String> pairs = {
      '10 mins before': "10 ደቂቃ",
      '30 mins before': "30 ደቂቃ",
      '1 hour before': "1 ሰዐት",
    };
    return pairs[value] ?? value;
  }

  static List<String> get reminders => [
        min10,
        min30,
        hour1,
      ];
}
