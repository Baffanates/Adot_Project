import 'package:shared_preferences/shared_preferences.dart';

class UserSimplePrefernce {
  static late SharedPreferences _preferences;
  static const String _ktoken = 'token';
  static const String _kuserId = 'userId';
  static const String _klanguage = 'english';
  static const String _kOnBoarded = 'onBoarded';
  static const String _kVitalsEntered = 'vitalsEntered';
  static const String _kNotification = 'notification';
  static const String _kfirstDay = 'first_app_istall_date';
  static const String _klastDangerSignSubmit = 'last_danger_sign_submit_date';

  static Future init() async =>
      _preferences = await SharedPreferences.getInstance();
  //user id
  static Future setUserId(String userId) async =>
      await _preferences.setString(_kuserId, userId);
  static String? getUserId() => _preferences.getString(_kuserId);
  static bool? getOnBoardingStatus() => _preferences.getBool(_kOnBoarded);

  //token

  static Future setToken(String token) async =>
      await _preferences.setString(_ktoken, token);
  static String? getToken() => _preferences.getString(_ktoken);

//language

  static Future setLanguage(String language) async =>
      await _preferences.setString(_klanguage, language);
  static String getLanguage() =>
      _preferences.getString(_klanguage) ?? "English";
// Onbaording
  static Future setOnBoardingStatus() async =>
      await _preferences.setBool(_kOnBoarded, true);

  static Future setVitalsEntered(bool value) async =>
      await _preferences.setBool(_kVitalsEntered, value);

  static bool? getVitalsEntered() => _preferences.getBool(_kVitalsEntered);
  static int getNewNotificationNumber() =>
      _preferences.getInt(_kNotification) ?? 0;
  static Future setNewNotificationNumber(int value) async =>
      await _preferences.setInt(_kNotification, value);

  static Future setFirstDay(String value) async =>
      await _preferences.setString(_kfirstDay, value);
  static String? getFirstDay() => _preferences.getString(_kfirstDay);
  static Future setLastDangerSignSubmit(String value) async =>
      await _preferences.setString(_klastDangerSignSubmit, value);
  static String? getLastDangerSignSubmit() =>
      _preferences.getString(_klastDangerSignSubmit);

  static Future setInsightIdForDeeplink(String value) async =>
      await _preferences.setString('insightId', value);
  static String? getInsightIdForDeeplink() =>
      _preferences.getString('insightId');
}
