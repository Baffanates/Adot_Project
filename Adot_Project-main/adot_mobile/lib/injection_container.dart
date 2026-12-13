import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/authentication/data/data_sources/authentication_remote_data_source.dart';
import 'package:adot_mobile/features/authentication/data/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/additional_vitals_usecase.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/resendOtp.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/reset_password.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/sendOtpUsecase.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/sign_up_usecase.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/verify_otp.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/additional_vitals/additional_vitals_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/forget_password/forget_password_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/log_in/log_in_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/sign_up/sign_up_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/verify_otp/verify_otp_bloc.dart';
import 'package:adot_mobile/features/chat/data/data_source/remote_data_source.dart';
import 'package:adot_mobile/features/chat/data/repository/chat_repository_imp.dart';
import 'package:adot_mobile/features/chat/domain/repository/chat_repository.dart';
import 'package:adot_mobile/features/chat/domain/usecase/chat_usecase.dart';
import 'package:adot_mobile/features/chat/presentation/bloc/chat_bloc/chat_bloc.dart';
import 'package:adot_mobile/features/chat_doctor/data/data_source/chat_remote_datasource.dart';
import 'package:adot_mobile/features/chat_doctor/data/repositories/chat_repositories_impl.dart';
import 'package:adot_mobile/features/chat_doctor/domain/repositories/chat_repositiories.dart';
import 'package:adot_mobile/features/chat_doctor/domain/usecases/get_chat_history_usecase.dart';
import 'package:adot_mobile/features/chat_doctor/domain/usecases/get_doctor_detail_usecase.dart';
import 'package:adot_mobile/features/chat_doctor/domain/usecases/send_message_usecase.dart';
import 'package:adot_mobile/features/chat_doctor/presentation/blocs/chat_history/chat_history_bloc.dart';

import 'package:adot_mobile/features/chat_doctor/presentation/blocs/online_user/online_user_bloc.dart';
import 'package:adot_mobile/features/chat_doctor/presentation/blocs/send_message/send_message_bloc.dart';
import 'package:adot_mobile/features/contraction_timer/data/data_sources/contraction_timer_local_data_source.dart';
import 'package:adot_mobile/features/contraction_timer/data/data_sources/contraction_timer_remote_data_source.dart';
import 'package:adot_mobile/features/contraction_timer/data/repositories/contraction_timer_repository_impl.dart';
import 'package:adot_mobile/features/contraction_timer/domain/repositories/contraction_timer_repository.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/get_contraction_timers_usecase.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/save_contraction_timer_usecase.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/contraction_timer/contraction_timer_bloc.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/contractions/contractions_bloc.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/get_contraction_timers/get_contraction_timers_bloc.dart';
import 'package:adot_mobile/features/dashboard/data/data_sources/dashboard_local_data_source.dart';
import 'package:adot_mobile/features/dashboard/data/data_sources/dashboard_remote_data_source.dart';
import 'package:adot_mobile/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:adot_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_did_you_know_by_day_usecase.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_did_you_know_usecase.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_pregnancy_data_usecase.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/bloc/did_you_know_previous_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/did_you_know_first/did_you_know_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/pregnancy_data/pregnancy_data_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/todays_insight_homepage/todays_insight_homepage_bloc.dart';
import 'package:adot_mobile/features/doctor_request/data/data_source/doctor_request_remote_data_source.dart';
import 'package:adot_mobile/features/doctor_request/data/repository/doctor_request_repository_impl.dart';
import 'package:adot_mobile/features/doctor_request/domain/repository/doctor_request_repository.dart';
import 'package:adot_mobile/features/doctor_request/domain/usecase/get_doctors_usecase.dart';
import 'package:adot_mobile/features/doctor_request/domain/usecase/update_status_usecase.dart';
import 'package:adot_mobile/features/doctor_request/presentation/bloc/get_doctors/get_doctors_bloc_bloc.dart';
import 'package:adot_mobile/features/doctor_request/presentation/bloc/update_status/update_status_bloc_bloc.dart';
import 'package:adot_mobile/features/insight/data/data_sources/insight_local_data_source.dart';
import 'package:adot_mobile/features/insight/data/data_sources/insight_remote_data_source.dart';
import 'package:adot_mobile/features/insight/data/repositories/insight_repository_impl.dart';
import 'package:adot_mobile/features/insight/domain/repositories/insight_repository.dart';
import 'package:adot_mobile/features/insight/domain/usecases/active_channels_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_all_categories_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_insights_by_topic_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_saved_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_todays_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/mark_as_read_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/save_insight_usecase.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/discover_insights_bloc/discover_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/insights/insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/recent_topics/recent_topics_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/saved_insights/saved_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/single_insight/single_insight_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/todays_insights/todays_insights_bloc.dart';
import 'package:adot_mobile/features/journaling/data/data%20source/journal_remote_data_source.dart';
import 'package:adot_mobile/features/journaling/data/repository/journal_repository.dart';
import 'package:adot_mobile/features/journaling/domain/repositories/journal_repository.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/add_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/delete_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/edit_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/get_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/search_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/presentation/bloc/get_all_journal/get_all_journal_bloc.dart';

import 'package:adot_mobile/features/journaling/presentation/bloc/journal_bloc/journal_bloc.dart';
import 'package:adot_mobile/features/kick_counter/data/data_source/kick_counter_local_datasource.dart';
import 'package:adot_mobile/features/kick_counter/data/data_source/kick_counter_remote_datasource.dart';
import 'package:adot_mobile/features/kick_counter/data/repository/kick_counter_repository_implementation.dart';
import 'package:adot_mobile/features/kick_counter/domain/repository/kick_counter_repository.dart';
import 'package:adot_mobile/features/kick_counter/domain/usecase/add_kick_usecase.dart';
import 'package:adot_mobile/features/kick_counter/domain/usecase/get_kick_list_usecase.dart';
import 'package:adot_mobile/features/kick_counter/presentation/bloc/getAllKicks/get_allkicks_bloc.dart';
import 'package:adot_mobile/features/kick_counter/presentation/bloc/kick_counter/kick_counter_bloc.dart';
import 'package:adot_mobile/features/notifications/data/datasource/notification_local_datasource.dart';
import 'package:adot_mobile/features/notifications/data/datasource/notification_remote_datasouce.dart';
import 'package:adot_mobile/features/notifications/data/repositories/Notification_repository_impl.dart';
import 'package:adot_mobile/features/notifications/domain/repository/notification_repository.dart';
import 'package:adot_mobile/features/notifications/domain/usecase/delete_notification_usecase.dart';
import 'package:adot_mobile/features/notifications/domain/usecase/get_notification_usecase.dart';
import 'package:adot_mobile/features/notifications/presentation/bloc/bloc/new_notification/new_notification_bloc.dart';
import 'package:adot_mobile/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:adot_mobile/features/quiz/data/data_source/quiz_remote_data_source.dart';
import 'package:adot_mobile/features/quiz/data/repository/quiz_repository_impl.dart';
import 'package:adot_mobile/features/quiz/domain/repository/quiz_repository.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_category_usecase.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz/quiz_bloc.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz_category/quiz_category_bloc.dart';
import 'package:adot_mobile/features/reminder/data/data_source/reminder_local_data_source.dart';
import 'package:adot_mobile/features/reminder/data/data_source/reminder_remote_data_source.dart';
import 'package:adot_mobile/features/reminder/data/repository/reminder_repository_impl.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/delete_appointment_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/delete_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/edit_appointment_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/edit_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/get_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/update_checklist_usecase.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/appointment_bloc/appointment_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/medication_bloc/medication_bloc.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_mobile/features/settings/data/data_sources/setting_local_data_source.dart';
import 'package:adot_mobile/features/settings/data/data_sources/setting_remote_data_source.dart';
import 'package:adot_mobile/features/settings/data/repositories/setting_repository_impl.dart';
import 'package:adot_mobile/features/settings/domain/repositories/setting_repository.dart';
import 'package:adot_mobile/features/settings/domain/usecases/add_feedback_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/change_password_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/delete_account_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/get_user_profile_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/log_out_account_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/update_user_profile_usecase.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/account_bloc/account_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/change_password_bloc/change_password_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/feedback/feedback_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/setting_bloc/setting_bloc.dart';
import 'package:adot_mobile/features/vitals/data/data_sources/remote_datasource/Vital_remote_datasource.dart';
import 'package:adot_mobile/features/vitals/data/data_sources/remote_datasource/vital_local_datasource.dart';
import 'package:adot_mobile/features/vitals/data/repositories/vital_repository_implementation.dart';
import 'package:adot_mobile/features/vitals/domain/repositories/vitals_repository.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/add_blood_pressure_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/add_sugar_level_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/add_weight_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/delete_blood_pressure_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/delete_sugar_level.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/delete_weight_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/edit_blood_pressure_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/edit_sugar_level_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/edit_weight_useCase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_Bp_graph_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_blood_pressure_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_sugar_graph_element.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_sugar_level_usecase.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_weight.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_weight_graph_element.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/BloodPressureBloc/blood_pressure_bloc_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_bp_list/get_all_bp_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_sugar_level_list/get_all_sugar_level_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_weight_list/get_all_weight_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_bp_graph/get_bp_graph_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_graph_element/get_graph_element_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/sugar_level_bloc/sugar_bloc_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/vital_bloc/vitals_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import 'features/journaling/data/data source/journal_local_data_source.dart';
import 'package:http/http.dart' as http;

final serviceLocator = GetIt.instance;

Future<void> init() async {
//---Authentication bloc
  serviceLocator.registerLazySingleton(() => http.Client());
  //bloc registration
  serviceLocator
      .registerFactory(() => VerifyOtpBloc(serviceLocator(), serviceLocator()));
  serviceLocator.registerFactory(
      () => ForgetPasswordBloc(serviceLocator(), serviceLocator()));
  serviceLocator.registerFactory(() => SignUpBloc(serviceLocator()));
  serviceLocator.registerFactory(() => LoginBloc(serviceLocator()));
  serviceLocator.registerFactory(() => AdditionalVitalsBloc(serviceLocator()));

  //usecase registration
  serviceLocator
      .registerLazySingleton(() => VerifyOtpUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => ResendOtpUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => ResetPasswordUsecase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => SendOtpUsecase(serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => SignUpUseCase(authenticationRepository: serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => LogInUseCase(authenticationRepository: serviceLocator()));
  serviceLocator.registerLazySingleton(() =>
      AdditionalVitalsUseCase(authenticationRepository: serviceLocator()));

//repository
  serviceLocator.registerLazySingleton<AuthenticationRepository>(() =>
      AuthenticationRepositoryImpl(
          authenticationRemoteDataSource: serviceLocator(),
          networkInfo: serviceLocator()));

//datasource
  serviceLocator.registerLazySingleton<AuthenticationRemoteDataSource>(
      () => AuthenticationRemoteDataSourceImpl(client: serviceLocator()));

//---Insight bloc

// bloc
  serviceLocator.registerFactory(
      () => DiscoverInsightsBloc(serviceLocator(), serviceLocator()));

// usecase
  serviceLocator.registerLazySingleton(
      () => GetAllCategoriesUseCase(insightRepository: serviceLocator()));

// repository
  serviceLocator.registerLazySingleton<InsightRepository>(() =>
      InsightRepositoryImpl(
          insightRemoteDataSource: serviceLocator(),
          networkInfo: serviceLocator()));

// datasource
  serviceLocator.registerLazySingleton<InsightRemoteDataSource>(
      () => InsightRemoteDataSourceImpl(client: serviceLocator()));
  serviceLocator.registerLazySingleton<InsightLocalDataSource>(
      () => InsightLocalDataSourceImpl());

//---Recent Topics bloc

// bloc
  serviceLocator.registerFactory(() => RecentTopicsBloc(serviceLocator()));

// usecase
  serviceLocator.registerLazySingleton(
      () => ActiveChannelsUseCase(insightRepository: serviceLocator()));

//---Insights bloc

// bloc
  serviceLocator.registerFactory(() => InsightsBloc(serviceLocator()));

// usecase
  serviceLocator.registerLazySingleton(
      () => GetTodaysInsightsUseCase(insightRepository: serviceLocator()));

//---Single insight bloc

// bloc
  serviceLocator.registerFactory(() =>
      SingleInsightBloc(serviceLocator(), serviceLocator(), serviceLocator()));

// usecase
  serviceLocator.registerLazySingleton(
      () => GetSingleInsightUseCase(insightRepository: serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => SaveInsightUsecase(insightRepository: serviceLocator()));

  serviceLocator.registerLazySingleton(
      () => MarkAsReadUseCase(insightRepository: serviceLocator()));

//---Saved insight bloc

// bloc
  serviceLocator.registerFactory(
      () => SavedInsightsBloc(serviceLocator(), serviceLocator()));

// usecase
  serviceLocator.registerLazySingleton(
      () => GetSavedInsightsUseCase(insightRepository: serviceLocator()));

//---Todays insight bloc

// bloc
  serviceLocator.registerFactory(
      () => TodaysInsightsBloc(serviceLocator(), serviceLocator()));

// usecase
  serviceLocator.registerLazySingleton(
      () => GetInsightsByTopicUseCase(insightRepository: serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => GetSearchedInsightsUseCase(insightRepository: serviceLocator()));

// ---- Contraction Timer Bloc

// bloc
  serviceLocator.registerFactory(() => ContractionTimerBloc(serviceLocator()));
  serviceLocator.registerFactory(() => ContractionsBloc(serviceLocator()));

// usecase
  serviceLocator.registerLazySingleton(() => SaveContractionTimerUseCase(
      contractionTimerRepository: serviceLocator()));

// repository
  serviceLocator.registerLazySingleton<ContractionTimerRepository>(
      () => ContractionTimerRepositoryImpl(
            contractionTimerRemoteDataSource: serviceLocator(),
            contractionTimerLocalDataSource: serviceLocator(),
            networkInfo: serviceLocator(),
          ));

// datasource
  serviceLocator.registerLazySingleton<ContractionTimerRemoteDataSource>(
      () => ContractionTimerRemoteDataSourceImpl(client: serviceLocator()));
  serviceLocator.registerLazySingleton<ContractionTimerLocalDataSource>(
      () => ContractionTimerLocalDataSourceImpl());

// ---- Get Contraction Timer Bloc

// bloc
  serviceLocator
      .registerFactory(() => GetContractionTimersBloc(serviceLocator()));
  serviceLocator.registerFactory(() => GetAllJournalBloc(
      getJournalUsecase: serviceLocator(),
      searchJournalUsecase: serviceLocator()));

// usecase
  serviceLocator.registerLazySingleton(
      () => GetContractionTimersUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => GetJournalUsecase(journalRepository: serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => SearchJournalUsecase(journalRepository: serviceLocator()));
  //---Weight vital

  //bloc
  serviceLocator.registerFactory(() => VitalsBloc(
      addWeightUsecase: serviceLocator(),
      editWeightUsecase: serviceLocator(),
      deleteWeightUsecase: serviceLocator()));

  serviceLocator.registerFactory(() => GetAllWeightListBloc(serviceLocator()));

  serviceLocator.registerFactory(() => BloodPressureBlocBloc(
        addBloodPressureUsecase: serviceLocator(),
        deleteBloodPressureUsecase: serviceLocator(),
        editBloodPressureUsecase: serviceLocator(),
      ));
  serviceLocator.registerFactory(() => GetAllBpListBloc(serviceLocator()));

  serviceLocator.registerFactory(() => SugarBlocBloc(
        addSugarLevelUsecase: serviceLocator(),
        deleteSugarLevelUsecase: serviceLocator(),
        editSugarLevelUsecase: serviceLocator(),
      ));
  serviceLocator
      .registerFactory(() => GetAllSugarLevelListBloc(serviceLocator()));
  serviceLocator.registerFactory(() => GetGraphElementBloc(
      weightGraph: serviceLocator(), sugarGraph: serviceLocator()));
  serviceLocator.registerFactory(() => GetBpGraphBloc(getBp: serviceLocator()));
  //usecase
  serviceLocator
      .registerLazySingleton(() => GetWeightListusecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => EditWeightUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => DeleteWeightUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => AddWeightusecase(serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => GetWeightGraphElement(repository: serviceLocator()));

  //blood
  serviceLocator.registerLazySingleton(
      () => GetBloodPressureListUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => EditBloodPressureUsecase(serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => DeleteBloodPressureUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => AddBloodPressureUsecase(serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => GetBpGraphUsecase(repository: serviceLocator()));

//sugar
  serviceLocator
      .registerLazySingleton(() => GetSugarLevelUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => EditSugarLevelUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => DeleteSugarLevelUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => AddSugarLevelUsecase(serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => GetSugarGraphElementUsecase(serviceLocator()));
  //repository

  serviceLocator.registerLazySingleton<VitalsRepository>(() =>
      VitalRepositoryImplementation(
          serviceLocator(), serviceLocator(), serviceLocator()));

  //datasource

  serviceLocator.registerLazySingleton<VitalRemoteDatasource>(
      () => VitalRemoteDatasourceImpl(client: serviceLocator()));
  serviceLocator.registerLazySingleton<VitalLocalDataSource>(
      () => VitalLocalDataSourceImpl());

  //kick counter
  //bloc
  serviceLocator.registerFactory(
      () => GetAllkicksBloc(getKickListUsecase: serviceLocator()));
  serviceLocator
      .registerFactory(() => KickCounterBloc(addKickUsecase: serviceLocator()));

  //usecase
  serviceLocator
      .registerLazySingleton(() => GetKickListUsecase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => AddKickUsecase(serviceLocator()));

  //repository
  serviceLocator.registerLazySingleton<KickCounterRepository>(() =>
      KickCounterRepositoryImplementation(
          serviceLocator(), serviceLocator(), serviceLocator()));

  //dataSource

  serviceLocator.registerLazySingleton<KickCounterRemoteDataSource>(
      () => KickCounterRemoteDataSourceImplementation(serviceLocator()));
  serviceLocator.registerLazySingleton<KickCounterLocalDataSource>(
      () => KickCounterLocalDataSourceImpl());

  //-----Setting Bloc
  //bloc

  serviceLocator
      .registerFactory(() => SettingBloc(serviceLocator(), serviceLocator()));
  serviceLocator.registerFactory(() => ChangePasswordBloc(serviceLocator()));
  serviceLocator.registerFactory(() => FeedbackBloc(serviceLocator()));

  //usecase
  serviceLocator.registerFactory(() => AddFeedbackUsecase(serviceLocator()));
  serviceLocator.registerFactory(
      () => GetUserProfileUseCase(repository: serviceLocator()));
  serviceLocator
      .registerFactory(() => UpdateUserProfileUseCase(serviceLocator()));
  serviceLocator.registerFactory(
      () => ChangePasswordUseCase(settingRepository: serviceLocator()));

  //repository
  serviceLocator
      .registerLazySingleton<SettingRepository>(() => SettingRepositoryImpl(
            settingRemoteDataSource: serviceLocator(),
            settingLocalDataSource: serviceLocator(),
            networkInfo: serviceLocator(),
          ));

  //dataSource

  serviceLocator.registerLazySingleton<SettingRemoteDataSource>(
      () => SettingRemoteDataSourceImpl(client: serviceLocator()));
  serviceLocator.registerLazySingleton<SettingLocalDataSource>(
      () => SettingLocalDataSourceImpl());

  //-----Account Bloc
  //bloc

  serviceLocator
      .registerFactory(() => AccountBloc(serviceLocator(), serviceLocator()));

  //usecase
  serviceLocator.registerFactory(
      () => DeleteAccountUseCase(settingRepository: serviceLocator()));
  serviceLocator.registerFactory(
      () => LogoutAccountUseCase(settingRepository: serviceLocator()));

  //-----TodaysInsightHomePage Bloc
  //bloc

  serviceLocator
      .registerFactory(() => TodaysInsightHomepageBloc(serviceLocator()));

  //-----Pregnancy Data Bloc
  //bloc

  serviceLocator.registerFactory(() => PregnancyDataBloc(serviceLocator()));
  serviceLocator.registerFactory(() => DidYouKnowBloc(
      getDidYouKnowUsecase: serviceLocator(),
      getDidYouKnowByDayUsecase: serviceLocator()));
  serviceLocator.registerFactory(() => DidYouKnowPreviousBloc(
      getDidYouKnowByDayUsecase: serviceLocator(),
      getDidYouKnowUsecase: serviceLocator()));

  //usecase
  serviceLocator.registerFactory(
      () => GetPregnancyDataUseCase(dashboardRepository: serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => GetDidYouKnowUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => GetDidYouKnowByDayUsecase(serviceLocator()));
  //repository
  serviceLocator
      .registerLazySingleton<DashboardRepository>(() => DashboardRepositoryImpl(
            dashboardRemoteDataSource: serviceLocator(),
            networkInfo: serviceLocator(),
            dashboardLocalDataSource: serviceLocator(),
          ));

  //dataSource

  serviceLocator.registerLazySingleton<DashboardRemoteDataSource>(
      () => DashboardRemoteDataSourceImpl(client: serviceLocator()));

  serviceLocator.registerLazySingleton<DashboardLocalDataSource>(
      () => DashboardLocalDataSourceImpl());

  //journal
  //bloc
  serviceLocator.registerFactory(() => JournalBloc(
      deleteJournalUsecase: serviceLocator(),
      addJournalUsecase: serviceLocator(),
      editJournalUsecase: serviceLocator()));

  //usecase
  serviceLocator.registerLazySingleton(
      () => EditJournalUsecase(journalRepository: serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => AddJournalUsecase(journalRepository: serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => DeleteJournalUsecase(journalRepository: serviceLocator()));
  //repo
  serviceLocator.registerLazySingleton<JournalRepository>(() =>
      JournalRepositoryImp(
          dataSource: serviceLocator(),
          networkInfo: serviceLocator(),
          localDataSource: serviceLocator()));

  //data source
  serviceLocator.registerLazySingleton<JournalLocalDataSource>(
      () => JournalLocalDataSourceImpl());
  serviceLocator.registerLazySingleton<JournalRemoteDataSource>(
      () => JournalRemoteDataSourceImp(serviceLocator()));

  //chat
  serviceLocator.registerFactory(() => ChatBloc(chatUsecase: serviceLocator()));

  //usecase
  serviceLocator
      .registerLazySingleton(() => ChatUsecase(repository: serviceLocator()));

  //repository
  serviceLocator.registerLazySingleton<ChatRepository>(
      () => ChatRepositoryImplementation(chatDataSource: serviceLocator()));

  //data source

  serviceLocator.registerLazySingleton<ChatRemoteDataSource>(
      () => ChatRemoteDataSourceImplementation(client: serviceLocator()));
  serviceLocator.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImpl(internetConnectionChecker: serviceLocator()));
  serviceLocator.registerLazySingleton<InternetConnectionChecker>(
      () => InternetConnectionChecker());

  // For appointment
  //bloc
  serviceLocator.registerFactory(() => AppointmentBloc(
      serviceLocator(), serviceLocator(), serviceLocator(), serviceLocator()));
  serviceLocator.registerFactory(() =>
      MedicationBloc(serviceLocator(), serviceLocator(), serviceLocator()));
  serviceLocator.registerFactory(() => FetchAppointmentsBloc(serviceLocator()));
  serviceLocator.registerFactory(() => FetchMedicationsBloc(serviceLocator()));

  //usecase
  serviceLocator
      .registerLazySingleton(() => AddAppointmentUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => EditAppointmentUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => DeleteAppointmentUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => UpdateChecklistUsecase(serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => AddMedicationUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => EditMedicationUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => DeleteMedicationUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => GetAppointmentUseCase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => GetMedicationsUseCase(serviceLocator()));

  //repository
  serviceLocator
      .registerLazySingleton<ReminderRepository>(() => ReminderRepositoryImpl(
            dataSource: serviceLocator(),
            localDataSource: serviceLocator(),
            networkInfo: serviceLocator(),
          ));

  //datasource
  serviceLocator.registerLazySingleton<ReminderRemoteDataSource>(
      () => ReminderRemoteDataSourceImpl(client: serviceLocator()));
  serviceLocator.registerLazySingleton<ReminderLocalDataSource>(
      () => ReminderLocalDataSourceImpl());
//notification
  //bloc
  serviceLocator.registerFactory(() => NotificationBloc(
      getNotificationUsecase: serviceLocator(),
      deleteNotificationUsecase: serviceLocator()));
  serviceLocator.registerFactory(() => NewNotificationBloc());

  //usecase
  serviceLocator
      .registerLazySingleton(() => GetNotificationUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => DeleteNotificationUsecase(serviceLocator()));

  //repository

  serviceLocator.registerLazySingleton<NotificationRepository>(() =>
      NotificationRepositoryImpl(
          remoteDatasource: serviceLocator(),
          localDatasource: serviceLocator(),
          networkInfo: serviceLocator()));
  serviceLocator.registerLazySingleton<NotificationRemoteDatasource>(
      () => NotificationRemoteDatasourceImpl());
  serviceLocator.registerLazySingleton<NotificationLocalDatasource>(
      () => NotificationLocalDatasourceImpl());

// quiz
  //bloc
  serviceLocator
      .registerFactory(() => QuizBloc(getQuizUsecase: serviceLocator()));
  serviceLocator.registerFactory(() => QuizCategoryBloc(serviceLocator()));

  //usecase
  serviceLocator.registerLazySingleton(() => GetQuizUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => GetQuizCategoryUsecase(serviceLocator()));

  //repository

  serviceLocator.registerLazySingleton<QuizRepository>(
      () => QuizRepositoryImpl(quizRemoteDataSource: serviceLocator()));

  serviceLocator.registerLazySingleton<QuizRemoteDataSource>(
      () => QuizRemoteDataSourceImpl(client: serviceLocator()));

//chat
  //bloc
  serviceLocator.registerFactory(() => SendMessageBloc(serviceLocator()));

  serviceLocator.registerFactory(() => ChatHistoryBloc(serviceLocator()));

  serviceLocator.registerFactory(() => OnlineUserBloc());

  //usecae
  serviceLocator
      .registerLazySingleton(() => GetChatHistoryUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => SendMessageUsecase(serviceLocator()));

//repositories
  serviceLocator.registerLazySingleton<DoctorChatRepository>(() =>
      DoctorChatRepositoryImpl(
          networkInfo: serviceLocator(), remoteDatasource: serviceLocator()));
  serviceLocator.registerLazySingleton<DoctorChatRemoteDatasource>(
      () => DoctorChatRemoteDatasourceImpl(client: serviceLocator()));


  // Doctors request

  //datasource
  serviceLocator.registerLazySingleton<DoctorRequestRemoteDataSource>(
      () => DoctorRequestRemoteDataSourceImpl(client: serviceLocator()));

  //repository
  serviceLocator.registerLazySingleton<DoctorRequestRepository>(
      () => DoctorRequestRepositoryImpl(doctorRequestRemoteDataSource: serviceLocator()));

  //usecae
  serviceLocator
      .registerLazySingleton(() => GetDoctorsUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => UpdateStatusUsecase(serviceLocator()));

  //bloc
  serviceLocator.registerFactory(() => GetDoctorsBlocBloc(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateStatusBlocBloc(serviceLocator()));
}
