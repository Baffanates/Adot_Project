String baseUrl = 'https://adot-testing.onrender.com/api';
// String baseUrl = 'https://adot-chat.onrender.com/api';
// String baseUrl = 'https://adot-backend-ij7jnmwh2q-zf.a.run.app';
String apiVersion = 'v2';
String verifyOtpUrl = '$baseUrl/$apiVersion/doctor/verify-otp';
String sendOtpUrl = '$baseUrl/$apiVersion/doctor/send-otp';
String resetPasswordUrl =
    '$baseUrl/$apiVersion/doctor/reset-password-from-phone';
String changePasswordUrl = '$baseUrl/$apiVersion/doctor/change-password';

String loginUrl = '$baseUrl/$apiVersion/doctor/login/';

String getWeightlistUrl = '$baseUrl/$apiVersion/doctor/vitals/weight/';
String getBloodPressureListUrl = '$baseUrl/$apiVersion/doctor/vitals/Bp/';
String getSugarLevelListUrl = '$baseUrl/$apiVersion/doctor/vitals/Bs/';
String getBpGraphUrl = '$baseUrl/$apiVersion/doctor/vitals/Bp/graph/';
String getsugarGraphUrl = '$baseUrl/$apiVersion/doctor/vitals/Bs/graph/';
String getWeightGraphUrl = '$baseUrl/$apiVersion/doctor/vitals/weight/graph/';
List<String> get monthAbbrevations => [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
String kickCounterUrl = '$baseUrl/$apiVersion/doctor/kick/';
String contractionUrl = '$baseUrl/$apiVersion/doctor/contraction/';
String calculateDueDateUrl = '$baseUrl/$apiVersion/doctor/calculate/due-date/';

String getPatientInfoUrl = '$baseUrl/$apiVersion/doctor/getPatientInfo/';
String searchHospitalsUrl = '$baseUrl/$apiVersion/hospital?keyword=';
String addHospitalUrl = '$baseUrl/$apiVersion/hospital';
String updateProfileUrl = '$baseUrl/$apiVersion/doctor/profile/update';
String getMedicationsUrl = '$baseUrl/$apiVersion/doctor/medications/';
String getAppointmentsUrl = '$baseUrl/$apiVersion/appointments/?userId=';
String getAllAppointmentsUrl = '$baseUrl/$apiVersion/appointments/all';
String getUpcomingAppointmentsUrl = '$baseUrl/$apiVersion/appointments/upcoming';
String createMedicationUrl = '$baseUrl/$apiVersion/doctor/medications/create/';
String createAppointmentUrl = '$baseUrl/$apiVersion/appointment/create/';
String editMedicationUrl = '$baseUrl/$apiVersion/doctor/medications/update';
String editAppointmentUrl = '$baseUrl/$apiVersion/appointment/';
String deleteAppointmentUrl = '$baseUrl/$apiVersion/appointment/';
String getAppointmentsInNext30DaysUrl = '$baseUrl/$apiVersion/appointments/next30days';

String editPatientInfoUrl =
    '$baseUrl/$apiVersion/doctor/updatepatientInfo?userId=';
String getPatientsUrl = '$baseUrl/$apiVersion/doctor/getMyPatients';
String getPatientsNext30DaysUrl = '$baseUrl/$apiVersion/doctor/due-30-days';
String getChatUserUrl = '$baseUrl/$apiVersion/chat/conversation';
String getChatHistoryUrl = '$baseUrl/$apiVersion/chat/conversation/';
String sendMessageUrl = '$baseUrl/$apiVersion/chat/message/';
String searchPatientUrl = '$baseUrl/$apiVersion/doctor/search/user';
String getDoctorProfile = '$baseUrl/$apiVersion/doctor/profile';
String addPatientDoctorUrl = '$baseUrl/$apiVersion/doctor/addDoctorPatient';
String addNewPatientUrl = '$baseUrl/$apiVersion/doctor/add/user';
String getPatientNoteUrl = '$baseUrl/$apiVersion/notes/';
String editPatientNoteUrl = '$baseUrl/$apiVersion/notes/';
String deletePatientNoteUrl = '$baseUrl/$apiVersion/notes/';
String addPatientNoteUrl = '$baseUrl/$apiVersion/notes/';
String getReferencesUrl = '$baseUrl/$apiVersion/doctor/ref';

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
