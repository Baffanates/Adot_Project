import 'package:easy_localization/easy_localization.dart';

String formatTrimesterSuperScript(int number) {
  if (number % 10 == 1 && number % 100 != 11) {
    return 'st'.tr();
  } else if (number % 10 == 2 && number % 100 != 12) {
    return 'nd'.tr();
  } else if (number % 10 == 3 && number % 100 != 13) {
    return 'rd'.tr();
  } else {
    return 'th'.tr();
  }
}
