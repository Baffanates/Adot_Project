import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/features/reminder/domain/entity/medication_types.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

// String baseUrl = 'https://adot-backend-ij7jnmwh2q-zf.a.run.app';
String baseUrl = 'https://adot-testing.onrender.com';
String apiVersion = 'v1';

const int mobileAppVersion = 1;

// Authentication
String signUpUrl = '$baseUrl/api/$apiVersion/signup/';
String verifyOtpUrl = '$baseUrl/api/$apiVersion/verifyOtp';
String resendOtpUrl = '$baseUrl/api/$apiVersion/resendOtp';
String loginUrl = '$baseUrl/api/$apiVersion/login/';
String additionalVitalsUrl = '$baseUrl/api/$apiVersion/updateProfile/';
String resetPasswordUrl = '$baseUrl/api/$apiVersion/resetPassword';
String sendOtpUrl = '$baseUrl/api/$apiVersion/sendOtp';
String resetOtpVerifyUrl = '$baseUrl/api/$apiVersion/resetOtpVerify';
String getDoctors = '$baseUrl/api/v2/my-doctors';
String updateDoctorStatus = '$baseUrl/api/v2/update/request/';

// Discover Insight
String getCategoriesUrl = '$baseUrl/api/$apiVersion/category';
String getRecentInsights = '$baseUrl/api/$apiVersion/topic/recent';
String getInsightsByTopicUrl = '$baseUrl/api/$apiVersion/insight/bytopic';
String getInsightUrl = '$baseUrl/api/$apiVersion/insight';
String getSavedInsightsUrl = '$baseUrl/api/$apiVersion/insight/saved';
String getTodaysInsightUrl = '$baseUrl/api/$apiVersion/insight/stage';
String getSearchedInsightsUrl =
    '$baseUrl/api/$apiVersion/insight/search/any?query=';
String searchSavedInsightsUrl =
    '$baseUrl/api/$apiVersion/insight/search/saved?query=';
String searchTodaysInsightsUrl =
    '$baseUrl/api/$apiVersion/insight/search/stage?query=';
String markAsReadInsightsUrl = '$baseUrl/api/$apiVersion/read/insight';

// Contraction Timer
String saveContractionTimersUrl = '$baseUrl/api/$apiVersion/ct/create';
String getContractionTimersUrl = '$baseUrl/api/$apiVersion/cts';
//vitals
//weight
String getWeightlistUrl = '$baseUrl/api/$apiVersion/weights/';
String editWeightUrl = '$baseUrl/api/$apiVersion/weight/';
String addWeightUrl = '$baseUrl/api/$apiVersion/weight/create/';
String deleteWeightUrl = '$baseUrl/api/$apiVersion/weight/delete/';
//blood pressure
String getBloodPressureListUrl = '$baseUrl/api/$apiVersion/bps/';
String editBloodPressureUrl = '$baseUrl/api/$apiVersion/bp/';
String addBloodPressureUrl = '$baseUrl/api/$apiVersion/bp/create/';
String deleteBloodPressureUrl = '$baseUrl/api/$apiVersion/bp/delete/';
String getBpUrl = '$baseUrl/api/$apiVersion/graph/bp';
//sugar level

String getSugarLevelListUrl = '$baseUrl/api/$apiVersion/sugars/';
String editSugarLevelUrl = '$baseUrl/api/$apiVersion/sugar/update/';
String addSugarLevelUrl = '$baseUrl/api/$apiVersion/sugar/create/';
String deleteSugarLevelUrl = '$baseUrl/api/$apiVersion/sugar/delete/';
String getsugarGraphUrl = '$baseUrl/api/$apiVersion/graph/sugar';
//kick counter

String getListKickUrl = '$baseUrl/api/$apiVersion/kick-counter';
String createKickUrl = '$baseUrl/api/$apiVersion/kick-counter/create';
String updateKickUrl = '$baseUrl/api/$apiVersion/kick-counter/';
String deleteKickUrl = '$baseUrl/api/$apiVersion/kick-counter/';

// Setting
String getUserProfileUrl =
    '$baseUrl/api/$apiVersion/profile?requestFrom=mobile';
String updateUserProfileUrl = '$baseUrl/api/$apiVersion/updateProfile';
String changePasswordUrl = '$baseUrl/api/$apiVersion/updatePass';
String logoutUrl = '$baseUrl/api/$apiVersion/logout';
String deleteAccountUrl = '$baseUrl/api/$apiVersion/delete';
String getWeightGraphUrl = '$baseUrl/api/$apiVersion/graph/weight';

// Pregnancy Data
String pregnancyDataUrl = '$baseUrl/api/$apiVersion/profile/gestationInfo';

//journal
String createJournalUrl = '$baseUrl/api/$apiVersion/journal/create';
String getJournalUrl = '$baseUrl/api/$apiVersion/journal';
String editJournalUrl = '$baseUrl/api/$apiVersion/journal/';
String deleteJournalUrl = '$baseUrl/api/$apiVersion/journal/';
String searchJournalUrl = '$baseUrl/api/$apiVersion/journal/search?query=';

//chat
String postChatUrl = '$baseUrl/api/$apiVersion/chat';

// reminders
String addAppointmentUrl = '$baseUrl/api/$apiVersion/appointment/create';
String editAppointmentUrl = '$baseUrl/api/$apiVersion/appointment/';
String deleteAppointmentUrl = '$baseUrl/api/$apiVersion/appointment/';
String addMedicationUrl = '$baseUrl/api/$apiVersion/medication/create';
String editMedicationUrl = '$baseUrl/api/$apiVersion/medication/';
String deleteMedicationUrl = '$baseUrl/api/$apiVersion/medication/';
String getAppointmentsUrl = '$baseUrl/api/$apiVersion/appointments';
String getMedicationsUrl = '$baseUrl/api/$apiVersion/medications';
String getNotificationUrl = '$baseUrl/api/$apiVersion/notifications';
String deleteNotificationUrl = '$baseUrl/api/$apiVersion/notification/';

// Quiz
String getQuizUrl = '$baseUrl/api/$apiVersion/quiz/question/category/';
String getQuizCategoryUrl = '$baseUrl/api/$apiVersion/quiz/getRandomCategory';
String feedbackUrl = '$baseUrl/api/$apiVersion/feedback/create';

String updateChecklistUrl = '$baseUrl/api/$apiVersion/appointment/';
String didYouKnowUrl = '$baseUrl/api/$apiVersion/funFact/currentPregnancy';
String didYouKnoByDayUrl = '$baseUrl/api/$apiVersion/funFact';
String checkAppVersion = '$baseUrl/api/$apiVersion/admin/version/number';
String getChatHistoryUrl = '$baseUrl/api/v2/chat/user/conversation';
String sendMessageUrl = '$baseUrl/api/v2/chat/message/';
// String getDoctorDetailUrl = '$baseUrl/api/v2/user/myDoctor';
List<String> get monthAbbrevations => [
      'jan'.tr(),
      'feb'.tr(),
      'mar'.tr(),
      'apr'.tr(),
      'may'.tr(),
      'jun'.tr(),
      'jul'.tr(),
      'aug'.tr(),
      'sep'.tr(),
      'oct'.tr(),
      'nov'.tr(),
      'dec'.tr(),
    ];
List<String> get quizCatchyPhrase => [
      'catchyPhrase1'.tr(),
      'catchyPhrase2'.tr(),
      'catchyPhrase3'.tr(),
      'catchyPhrase4'.tr(),
      'catchyPhrase5'.tr(),
      'catchyPhrase6'.tr(),
      'catchyPhrase7'.tr(),
      'catchyPhrase8'.tr(),
      'catchyPhrase9'.tr(),
      'catchyPhrase10'.tr(),
      'catchyPhrase11'.tr()
    ];

List<String> get dangerSignQuestion => [
      'danngerSignQuestion1'.tr(),
      'danngerSignQuestion2'.tr(),
      'danngerSignQuestion3'.tr(),
      'danngerSignQuestion4'.tr(),
      'danngerSignQuestion5'.tr(),
      'danngerSignQuestion6'.tr(),
      'danngerSignQuestion7'.tr(),
      'danngerSignQuestion8'.tr(),
      'danngerSignQuestion9'.tr(),
      'danngerSignQuestion10'.tr(),
      'danngerSignQuestion11'.tr(),
      'danngerSignQuestion12'.tr(),
      'danngerSignQuestion13'.tr(),
    ];

List<String> get laborSignQuestions => [
      'laborSignQuestion1'.tr(),
      'laborSignQuestion2'.tr(),
      'laborSignQuestion3'.tr(),
      'laborSignQuestion4'.tr(),
      'laborSignQuestion5'.tr(),
      'laborSignQuestion6'.tr(),
      'laborSignQuestion7'.tr(),
    ];

const bloodTypes = [
  'A+',
  'A-',
  'B+',
  'B-',
  'AB+',
  'AB-',
  'O+',
  'O-',
];

const Map<String, Locale> supportedLocales = {
  'English': Locale('en', 'US'),
  'Amharic': Locale('am', 'ET')
};

List<String> timeStringsHourly = [
  "12:00 AM",
  "1:00 AM",
  "2:00 AM",
  "3:00 AM",
  "4:00 AM",
  "5:00 AM",
  "6:00 AM",
  "7:00 AM",
  "8:00 AM",
  "9:00 AM",
  "10:00 AM",
  "11:00 AM",
  "12:00 PM",
  "1:00 PM",
  "2:00 PM",
  "3:00 PM",
  "4:00 PM",
  "5:00 PM",
  "6:00 PM",
  "7:00 PM",
  "8:00 PM",
  "9:00 PM",
  "10:00 PM",
  "11:00 PM"
];

Map<String, String> medicationTypesImages = {
  MedicationTypes.pills: AppImages.pill,
  MedicationTypes.suppositories: AppImages.capusle,
  MedicationTypes.injection: AppImages.vial,
  MedicationTypes.inhaler: AppImages.inhaler,
  MedicationTypes.syrup: AppImages.syrup
};

// Hive box names
const String userBox = 'userBox';

const String insightBox = 'insightBox';

const String kickBox = 'kickBox';
const String bloodPressureBox = 'bloodPressureBox';
const String sugarLevelBox = 'sugarLevelBox';
const String weightBox = 'weightBox';
const String journalBox = 'journalBox';
const String appointmentBox = 'appointmentBox';
const String medicationBox = 'medicationBox';
const String chatBox = 'chatBox';
const String contractionBox = 'contractionBox';
const String dashboardBox = 'dashboardBox';

const String playStoreURL =
    "https://play.google.com/store/apps/details?id=org.a2sv.adot_mobile";
