import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class CustomMaterialLocalizations extends DefaultMaterialLocalizations {
  @override
  String get cancelButtonLabel => 'cancel'.tr();

  @override
  String get okButtonLabel => 'ok'.tr();

  @override
  String get timePickerInputHelpText => 'selectTime'.tr();

  @override
  String get timePickerHourLabel => 'hour'.tr();
  @override
  String get timePickerMinuteLabel => 'minute'.tr();

  @override
  String get invalidTimeLabel => 'invalidTime'.tr();
}

class CustomLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const CustomLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'en';

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      SynchronousFuture<MaterialLocalizations>(CustomMaterialLocalizations());

  @override
  bool shouldReload(CustomLocalizationsDelegate old) => false;
}
