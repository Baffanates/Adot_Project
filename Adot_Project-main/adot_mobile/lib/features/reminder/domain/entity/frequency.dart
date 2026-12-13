import 'package:easy_localization/easy_localization.dart';

class MedicationFrequency {
  static String get none => 'none'.tr();
  static String get every4Hours => 'every_4_hours'.tr();
  static String get every6Hours => 'every_6_hours'.tr();
  static String get every8Hours => 'every_8_hours'.tr();
  static String get every12Hours => 'every_12_hours'.tr();
  static String get everyDay => 'every_day'.tr();
  static String get every2Days => 'every_2_days'.tr();
  static String get everyWeek => 'every_week'.tr();

  static getEnglishMapping(String value) {
    Map<String, String> pairs = {
      "ምንም": "None",
      "በየ 4 ሰዓት": "Every 4 hours",
      "በየ 6 ሰዓት": "Every 6 hours",
      "በየ 8 ሰዓት": "Every 8 hours",
      "በየ 12 ሰዓት": "Every 12 hours",
      'በየቀኑ': 'Every day',
      'በየ 2 ቀኑ': 'Every 2 days',
      'በየ ሳምንቱ': 'Every week',
    };

    return pairs[value] ?? value;
  }

  static getAmharicMapping(String value) {
    Map<String, String> pairs = {
      "None": "ምንም",
      "Every 4 hours": "በየ 4 ሰዓት",
      "Every 6 hours": "በየ 6 ሰዓት",
      "Every 8 hours": "በየ 8 ሰዓት",
      "Every 12 hours": "በየ 12 ሰዓት",
      "Every day": 'በየቀኑ',
      "Every 2 days": 'በየ 2 ቀኑ',
      "Every week": 'በየ ሳምንቱ',
    };
    return pairs[value] ?? value;
  }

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
  static String get none => 'none'.tr();
  static String get everyDay => 'every_day'.tr();
  static String get every2Days => 'every_2_days'.tr();
  static String get everyWeek => 'every_week'.tr();
  static String get every2Weeks => 'every_2_weeks'.tr();
  static String get everyMonth => 'every_month'.tr();
  static String get every3Months => 'every_3_months'.tr();
  static String get every6Months => 'every_6_months'.tr();
  static String get everyYear => 'every_year'.tr();

  static getEnglishMapping(String value) {
    Map<String, String> pairs = {
      "ምንም": "None",
      'በየቀኑ': 'Every day',
      'በየ 2 ቀኑ': 'Every 2 days',
      'በየ ሳምንቱ': 'Every week',
      'በየ 2 ሳምንቱ': 'Every 2 weeks',
      'በየ ወር': 'Every month',
      'በየ 3 ወር': 'Every 3 months',
      'በየ 6 ወር': 'Every 6 months',
      'በየ ዓመት': 'Every year',
    };

    return pairs[value] ?? value;
  }

  static getAmharicMapping(String value) {
    Map<String, String> pairs = {
      "None": "ምንም",
      "Every day": 'በየቀኑ',
      "Every 2 days": 'በየ 2 ቀኑ',
      "Every week": 'በየ ሳምንቱ',
      "Every 2 weeks": 'በየ 2 ሳምንቱ',
      "Every month": 'በየ ወር',
      "Every 3 months": 'በየ 3 ወር',
      "Every 6 months": 'በየ 6 ወር',
      "Every year": 'በየ ዓመት',
    };
    return pairs[value] ?? value;
  }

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
