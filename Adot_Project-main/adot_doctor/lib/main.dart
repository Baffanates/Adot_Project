import 'package:adot_doctor/core/routes/app_router.dart';
import 'package:adot_doctor/core/utils/firebase_messaging_config.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/appointment_bloc/appointment_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_all_appointments_bloc/fetch_all_appointments_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_upcoming_bloc/fetch_upcoming_bloc_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/get_appointments_next30_days_bloc/get_appointments_next30_days_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/add_hospital_bloc/add_hospital_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/change_password_bloc/change_password_bloc_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/doctor_onboarding_bloc/doctor_onboarding_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/get_doctor_profile/get_doctor_profile_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/reset_password_bloc/reset_password_bloc_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/search_hospital_bloc/search_hospital_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/send_otp_bloc/send_otp_bloc_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/verify_otp_bloc/verify_otp_bloc_bloc.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/chat_history/chat_history_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/chat_user/chat_user_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/online_user/online_user_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/send_message/send_message_bloc.dart';
import 'package:adot_doctor/features/notifications/presentation/bloc/bloc/new_notification/new_notification_bloc.dart';
import 'package:adot_doctor/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients_next30_days_bloc/get_patients_next30_days_bloc_bloc.dart';
import 'package:adot_doctor/features/tools/presentation/bloc/get_due_date/get_due_date_bloc.dart';
import 'package:adot_doctor/features/tools/presentation/bloc/get_references/get_references_bloc.dart';
import 'package:adot_doctor/features/homepage/presentation/bloc/get_homepage/get_homepage_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/add_new_patient/add_new_patient_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/add_patient_doctor/add_patient_doctor_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/edit_patient_info/edit_patient_info_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patient_note/get_patient_note_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients/get_patients_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients_homepage/get_patients_homepage_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/patient_info/patient_info_bloc.dart';
import 'package:adot_doctor/features/medication/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_doctor/features/medication/presentation/bloc/medication_bloc/medication_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/patient_note/patient_note_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/search_patient/search_patient_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_graph/blood_pressure_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_listing/blood_pressure_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_graph/sugar_level_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_listing/sugar_level_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_graph_listing/weight_graph_listing_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/log_in/log_in_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_listing/weight_listing_bloc.dart';
import 'package:adot_doctor/features/contraction_timer/presentation/bloc/get_contraction_timers/get_contraction_timers_bloc.dart';
import 'package:adot_doctor/features/kick_counter/presentation/bloc/getAllKicks/get_allkicks_bloc.dart';
import 'package:adot_doctor/injection_container.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("Handling a background message: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  await UserSimplePrefernce.init();
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(MultiBlocProvider(
      providers: [
        BlocProvider<LoginBloc>(
          create: (context) => serviceLocator<LoginBloc>(),
        ),
        BlocProvider<VerifyOtpBlocBloc>(
          create: (context) => serviceLocator<VerifyOtpBlocBloc>(),
        ),
        BlocProvider<SendOtpBlocBloc>(
          create: (context) => serviceLocator<SendOtpBlocBloc>(),
        ),
        BlocProvider<ResetPasswordBlocBloc>(
          create: (context) => serviceLocator<ResetPasswordBlocBloc>(),
        ),
        BlocProvider<WeightListingBloc>(
          create: (context) => serviceLocator<WeightListingBloc>(),
        ),
        BlocProvider<WeightGraphListingBloc>(
          create: (context) => serviceLocator<WeightGraphListingBloc>(),
        ),
        BlocProvider<SugarLevelListingBloc>(
          create: (context) => serviceLocator<SugarLevelListingBloc>(),
        ),
        BlocProvider<SugarLevelGraphBloc>(
          create: (context) => serviceLocator<SugarLevelGraphBloc>(),
        ),
        BlocProvider<BloodPressureGraphBloc>(
          create: (context) => serviceLocator<BloodPressureGraphBloc>(),
        ),
        BlocProvider<BloodPressureListingBloc>(
          create: (context) => serviceLocator<BloodPressureListingBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetAllkicksBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetContractionTimersBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<PatientInfoBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetContractionTimersBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<SearchHospitalBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<AddHospitalBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<DoctorOnboardingBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<FetchAppointmentsBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<AppointmentBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<FetchMedicationsBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<EditPatientInfoBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<MedicationBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<ChatUserBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<ChatHistoryBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<SendMessageBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetHomepageBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetPatientsBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetPatientsHomePageBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<FetchAllAppointmentsBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetDueDateBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<ChangePasswordBlocBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<OnlineUserBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetReferencesBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<SearchPatientBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetDoctorProfileBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<AddPatientDoctorBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<AddNewPatientBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<PatientNoteBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetPatientNoteBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<NewNotificationBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<FetchUpcomingBlocBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<NotificationBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetAppointmentsNext30DaysBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<GetPatientsNext30DaysBlocBloc>(),
        ),
      ],
      child: AppRouter(),
    ));
  });
}
