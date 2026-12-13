import 'package:easy_localization/easy_localization.dart';

class MealTime {
  static String get beforeMeal => 'before_meal'.tr();
  static String get afterMeal => 'after_meal'.tr();

  static getEnglishMapping(String value) {
    Map<String, String> pairs = {
      beforeMeal: 'Before Meal',
      afterMeal: 'After Meal',
    };

    return pairs[value] ?? value;
  }

  static getAmharicMapping(String value) {
    Map<String, String> pairs = {
      'Before Meal': 'ከምግብ በፊት',
      'After Meal': 'ከምግብ በኋላ',
    };

    return pairs[value] ?? value;
  }

  static List<String> get choices => <String>[
        beforeMeal,
        afterMeal,
      ];
}
