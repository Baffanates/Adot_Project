import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/routes/app_router.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/core/utils/firebase_messaging_config.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/additional_vitals/additional_vitals_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/forget_password/forget_password_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/log_in/log_in_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/sign_up/sign_up_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/verify_otp/verify_otp_bloc.dart';
import 'package:adot_mobile/features/chat/presentation/bloc/chat_bloc/chat_bloc.dart';
import 'package:adot_mobile/features/chat_doctor/presentation/blocs/chat_history/chat_history_bloc.dart';

import 'package:adot_mobile/features/chat_doctor/presentation/blocs/online_user/online_user_bloc.dart';
import 'package:adot_mobile/features/chat_doctor/presentation/blocs/send_message/send_message_bloc.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/contraction_timer/contraction_timer_bloc.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/contractions/contractions_bloc.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/get_contraction_timers/get_contraction_timers_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/bloc/did_you_know_previous_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/did_you_know_first/did_you_know_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/pregnancy_data/pregnancy_data_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/todays_insight_homepage/todays_insight_homepage_bloc.dart';
import 'package:adot_mobile/features/doctor_request/presentation/bloc/get_doctors/get_doctors_bloc_bloc.dart';
import 'package:adot_mobile/features/doctor_request/presentation/bloc/update_status/update_status_bloc_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/discover_insights_bloc/discover_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/insights/insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/recent_topics/recent_topics_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/todays_insights/todays_insights_bloc.dart';
import 'package:adot_mobile/features/journaling/presentation/bloc/get_all_journal/get_all_journal_bloc.dart';
import 'package:adot_mobile/features/journaling/presentation/bloc/journal_bloc/journal_bloc.dart';
import 'package:adot_mobile/features/kick_counter/presentation/bloc/getAllKicks/get_allkicks_bloc.dart';
import 'package:adot_mobile/features/kick_counter/presentation/bloc/kick_counter/kick_counter_bloc.dart';
import 'package:adot_mobile/features/notifications/presentation/bloc/bloc/new_notification/new_notification_bloc.dart';
import 'package:adot_mobile/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz/quiz_bloc.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz_category/quiz_category_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/appointment_bloc/appointment_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/medication_bloc/medication_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/account_bloc/account_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/change_password_bloc/change_password_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/feedback/feedback_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/setting_bloc/setting_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/BloodPressureBloc/blood_pressure_bloc_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_bp_list/get_all_bp_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_sugar_level_list/get_all_sugar_level_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_weight_list/get_all_weight_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_bp_graph/get_bp_graph_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_graph_element/get_graph_element_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/sugar_level_bloc/sugar_bloc_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/vital_bloc/vitals_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/saved_insights/saved_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/single_insight/single_insight_bloc.dart';
import 'package:adot_mobile/firebase_options.dart';
import 'package:adot_mobile/injection_container.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:hive_flutter/adapters.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  await UserSimplePrefernce.init();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseMessaging.instance.getInitialMessage();
  await Hive.initFlutter();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => serviceLocator<SignUpBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<LoginBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<AdditionalVitalsBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<VerifyOtpBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<ForgetPasswordBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<DiscoverInsightsBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<RecentTopicsBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<InsightsBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<SingleInsightBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<SavedInsightsBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<TodaysInsightsBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<ContractionTimerBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<GetContractionTimersBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<VitalsBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<BloodPressureBlocBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<SugarBlocBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<GetAllkicksBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<KickCounterBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<SettingBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<ChangePasswordBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<AccountBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<TodaysInsightHomepageBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<GetAllWeightListBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<GetAllBpListBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<GetAllSugarLevelListBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<GetGraphElementBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<PregnancyDataBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<JournalBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<GetAllJournalBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<GetBpGraphBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<ChatBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<AppointmentBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<MedicationBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<FetchAppointmentsBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<FetchMedicationsBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<NotificationBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<FeedbackBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<NewNotificationBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<QuizBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<QuizCategoryBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<DidYouKnowBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<ContractionsBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<DidYouKnowPreviousBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<ChatHistoryBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<SendMessageBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<OnlineUserBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<GetDoctorsBlocBloc>(),
          ),
          BlocProvider(
            create: (context) => serviceLocator<UpdateStatusBlocBloc>(),
          ),
        ],
        child: EasyLocalization(
            startLocale: supportedLocales["English"],
            supportedLocales: supportedLocales.values.toList(),
            path: 'assets/translations',
            child: AppRouter()),
      ),
    );
  });
}
