import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/appointment/data/data_source/appointment_remote_data_source.dart';
import 'package:adot_doctor/features/appointment/data/repository/appointment_repository_impl.dart';
import 'package:adot_doctor/features/appointment/domain/repository/appointment_repository.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/delete_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/edit_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_all_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_next30_days.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_upcoming_appointment.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/appointment_bloc/appointment_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_all_appointments_bloc/fetch_all_appointments_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_upcoming_bloc/fetch_upcoming_bloc_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/get_appointments_next30_days_bloc/get_appointments_next30_days_bloc.dart';
import 'package:adot_doctor/features/authentication/data/data_sources/authentication_remote_data_source.dart';
import 'package:adot_doctor/features/authentication/data/repositories/authentication_repository.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/add_hospital_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/change_password_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/doctor_onboarding_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/get_doctor_profile_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/reset_password_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/search_hospital_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/send_otp_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/verify_otp_usecase.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/add_hospital_bloc/add_hospital_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/change_password_bloc/change_password_bloc_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/doctor_onboarding_bloc/doctor_onboarding_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/get_doctor_profile/get_doctor_profile_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/log_in/log_in_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/reset_password_bloc/reset_password_bloc_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/search_hospital_bloc/search_hospital_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/send_otp_bloc/send_otp_bloc_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/verify_otp_bloc/verify_otp_bloc_bloc.dart';
import 'package:adot_doctor/features/chat/data/data_source/chat_remote_datasource.dart';
import 'package:adot_doctor/features/chat/data/repositories/chat_repositories_impl.dart';
import 'package:adot_doctor/features/chat/domain/repositories/chat_repositiories.dart';
import 'package:adot_doctor/features/chat/domain/usecases/get_chat_history_usecase.dart';
import 'package:adot_doctor/features/chat/domain/usecases/get_chat_user_usecase.dart';
import 'package:adot_doctor/features/chat/domain/usecases/send_message_usecase.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/chat_history/chat_history_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/chat_user/chat_user_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/online_user/online_user_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/send_message/send_message_bloc.dart';
import 'package:adot_doctor/features/notifications/data/datasource/notification_remote_datasouce.dart';
import 'package:adot_doctor/features/notifications/data/repositories/Notification_repository_impl.dart';
import 'package:adot_doctor/features/notifications/domain/repository/notification_repository.dart';
import 'package:adot_doctor/features/notifications/domain/usecase/delete_notification_usecase.dart';
import 'package:adot_doctor/features/notifications/domain/usecase/get_notification_usecase.dart';
import 'package:adot_doctor/features/notifications/presentation/bloc/bloc/new_notification/new_notification_bloc.dart';
import 'package:adot_doctor/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_next30_days_usecase.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients_next30_days_bloc/get_patients_next30_days_bloc_bloc.dart';
import 'package:adot_doctor/features/tools/data/data_sources/tools_remote_data_source.dart';
import 'package:adot_doctor/features/tools/data/repositories/tools_repository_impl.dart';
import 'package:adot_doctor/features/tools/domain/repositories/tools_repository.dart';
import 'package:adot_doctor/features/tools/domain/usecases/get_due_date_usecase.dart';
import 'package:adot_doctor/features/tools/domain/usecases/get_references_usecase.dart';
import 'package:adot_doctor/features/tools/presentation/bloc/get_due_date/get_due_date_bloc.dart';
import 'package:adot_doctor/features/tools/presentation/bloc/get_references/get_references_bloc.dart';
import 'package:adot_doctor/features/homepage/data/data_sources/homepage_remote_data_source.dart';
import 'package:adot_doctor/features/homepage/data/repositories/homepage_repository_impl.dart';
import 'package:adot_doctor/features/homepage/domain/repositories/homepage_repository.dart';
import 'package:adot_doctor/features/homepage/domain/usecases/get_homepage_info_usecase.dart';
import 'package:adot_doctor/features/homepage/presentation/bloc/get_homepage/get_homepage_bloc.dart';
import 'package:adot_doctor/features/patient/data/data_source/patient_remote_data_source.dart';
import 'package:adot_doctor/features/patient/data/repositories/patient_info_repository.dart';
import 'package:adot_doctor/features/patient/domain/repositories/patient_info_repository.dart';
import 'package:adot_doctor/features/patient/domain/usecases/addNewPatientUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/addPateientNoteUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/addPatientDoctorUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/delete_patient_note_usecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/editPatientNoteUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/edit_patient_info_usecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patient_info_usecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patient_notes_usecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/search_patient_usecase.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/add_new_patient/add_new_patient_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/add_patient_doctor/add_patient_doctor_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/edit_patient_info/edit_patient_info_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patient_note/get_patient_note_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients/get_patients_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients_homepage/get_patients_homepage_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/patient_info/patient_info_bloc.dart';
import 'package:adot_doctor/features/medication/data/data_source/medication_remote_data_source.dart';
import 'package:adot_doctor/features/medication/data/repository/medication_repository_impl.dart';
import 'package:adot_doctor/features/medication/domain/repository/medication_repository.dart';
import 'package:adot_doctor/features/medication/domain/usecase/add_medication_usecase.dart';
import 'package:adot_doctor/features/medication/domain/usecase/edit_medication_usecase.dart';
import 'package:adot_doctor/features/medication/domain/usecase/get_medication_usecase.dart';
import 'package:adot_doctor/features/medication/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_doctor/features/medication/presentation/bloc/medication_bloc/medication_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/patient_note/patient_note_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/search_patient/search_patient_bloc.dart';
import 'package:adot_doctor/features/vitals/data/data_source/vitals_remote_data_source.dart';
import 'package:adot_doctor/features/vitals/data/repositories/vitals_repositories_impl.dart';
import 'package:adot_doctor/features/vitals/domain/repositories/vital_repository.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_Bp_graph_usecase.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_blood_pressure_usecase.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_sugar_graph_element.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_sugar_level_usecase.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_weight.dart';
import 'package:adot_doctor/features/vitals/domain/usecases/get_weight_graph_element.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_graph/blood_pressure_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_listing/blood_pressure_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_graph/sugar_level_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_listing/sugar_level_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_graph_listing/weight_graph_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_listing/weight_listing_bloc.dart';
import 'package:adot_doctor/features/contraction_timer/data/data_sources/contraction_timer_remote_data_source.dart';
import 'package:adot_doctor/features/contraction_timer/data/repositories/contraction_timer_repository_impl.dart';
import 'package:adot_doctor/features/contraction_timer/domain/repositories/contraction_timer_repository.dart';
import 'package:adot_doctor/features/contraction_timer/domain/usecases/get_contraction_timers_usecase.dart';
import 'package:adot_doctor/features/contraction_timer/presentation/bloc/get_contraction_timers/get_contraction_timers_bloc.dart';
import 'package:adot_doctor/features/kick_counter/data/data_sources/kick_counter_remote_data_source.dart';
import 'package:adot_doctor/features/kick_counter/data/repository/kick_counter_repository_implementation.dart';
import 'package:adot_doctor/features/kick_counter/domain/repository/kick_counter_repository.dart';
import 'package:adot_doctor/features/kick_counter/domain/usecase/get_kick_list_usecase.dart';
import 'package:adot_doctor/features/kick_counter/presentation/bloc/getAllKicks/get_allkicks_bloc.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';

final serviceLocator = GetIt.instance;

Future<void> init() async {
//---Authentication bloc
  serviceLocator.registerLazySingleton(() => http.Client());
  serviceLocator.registerLazySingleton<InternetConnectionChecker>(
      () => InternetConnectionChecker());
  serviceLocator.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImpl(internetConnectionChecker: serviceLocator()));

  //bloc registration
  serviceLocator.registerFactory(() => LoginBloc(serviceLocator()));
  serviceLocator.registerFactory(
      () => VerifyOtpBlocBloc(verifyOtpUsecase: serviceLocator()));
  serviceLocator
      .registerFactory(() => SendOtpBlocBloc(sendOtpUsecase: serviceLocator()));
  serviceLocator.registerFactory(
      () => ResetPasswordBlocBloc(resetPasswordUsecase: serviceLocator()));
  serviceLocator.registerFactory(
      () => ChangePasswordBlocBloc(changePasswordUsecase: serviceLocator()));
  //usecase registration
  serviceLocator.registerLazySingleton(
      () => LogInUseCase(authenticationRepository: serviceLocator()));

  serviceLocator.registerLazySingleton(() => SendOtpUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => VerifyOtpUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => ResetPasswordUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => ChangePasswordUsecase(serviceLocator()));
  //repository
  serviceLocator.registerLazySingleton<AuthenticationRepository>(() =>
      AuthenticationRepositoryImpl(
          authenticationRemoteDataSource: serviceLocator(),
          networkInfo: serviceLocator()));

//datasource
  serviceLocator.registerLazySingleton<AuthenticationRemoteDataSource>(
      () => AuthenticationRemoteDataSourceImpl(client: serviceLocator()));

  //vitals
//bloc
  serviceLocator.registerFactory(
      () => WeightListingBloc(getWeightListusecase: serviceLocator()));
  serviceLocator.registerFactory(
      () => WeightGraphListingBloc(getWeightGraphElement: serviceLocator()));

  serviceLocator.registerFactory(
      () => SugarLevelListingBloc(getSugarLevelUsecase: serviceLocator()));
  serviceLocator.registerFactory(
      () => SugarLevelGraphBloc(getSugarGraphElementUsecase: serviceLocator()));
  serviceLocator
      .registerFactory(() => BloodPressureListingBloc(serviceLocator()));
  serviceLocator
      .registerFactory(() => BloodPressureGraphBloc(serviceLocator()));
  //usecase
  serviceLocator
      .registerLazySingleton(() => GetWeightListusecase(serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => GetWeightGraphElementUsecase(repository: serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => GetSugarLevelUsecase(serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => GetSugarGraphElementUsecase(serviceLocator()));

  serviceLocator.registerLazySingleton(
      () => GetBloodPressureListUsecase(serviceLocator()));

  serviceLocator.registerLazySingleton(
      () => GetBpGraphUsecase(repository: serviceLocator()));

  //repository
  serviceLocator.registerLazySingleton<VitalsRepository>(
      () => VitalsRepositoryImpl(serviceLocator(), serviceLocator()));

  //datasource
  serviceLocator.registerLazySingleton<VitalsRemoteDatasource>(
      () => VitalsRemoteDatasourceImpl(client: serviceLocator()));
  // kick counter
  serviceLocator.registerLazySingleton<KickCounterRemoteDataSource>(
      () => KickCounterRemoteDataSourceImplementation(serviceLocator()));

  serviceLocator.registerLazySingleton<KickCounterRepository>(() =>
      KickCounterRepositoryImplementation(serviceLocator(), serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => GetKickListUsecase(serviceLocator()));

  serviceLocator.registerFactory(
      () => GetAllkicksBloc(getKickListUsecase: serviceLocator()));

  // Contraction timer
  serviceLocator.registerLazySingleton<ContractionTimerRemoteDataSource>(
      () => ContractionTimerRemoteDataSourceImpl(client: serviceLocator()));

  serviceLocator.registerLazySingleton<ContractionTimerRepository>(() =>
      ContractionTimerRepositoryImpl(
          contractionTimerRemoteDataSource: serviceLocator(),
          networkInfo: serviceLocator()));

  serviceLocator.registerLazySingleton(
      () => GetContractionTimersUseCase(serviceLocator()));

  serviceLocator
      .registerFactory(() => GetContractionTimersBloc(serviceLocator()));

  //patient details
  //bloc
  serviceLocator.registerFactory(() => PatientInfoBloc(serviceLocator()));
  serviceLocator.registerFactory(() => EditPatientInfoBloc(serviceLocator()));
  serviceLocator.registerFactory(() => GetPatientsBloc(serviceLocator()));
  serviceLocator
      .registerFactory(() => GetPatientsHomePageBloc(serviceLocator()));

  //usecase
  serviceLocator.registerLazySingleton(
      () => GetPatientInfoUsecase(patientInfoRepository: serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => EditPatientInfoUsecase(serviceLocator()));
  serviceLocator.registerLazySingleton(
      () => GetPatientsUseCase(patientInfoRepository: serviceLocator()));

  //repository
  serviceLocator.registerLazySingleton<PatientInfoRepository>(
      () => PatientInfoRepositoryImpl(serviceLocator(), serviceLocator()));

  //datasource
  serviceLocator.registerLazySingleton<PatientRemoteDatasource>(
      () => PatientRemoteDatasourceImpl(client: serviceLocator()));
  // onboarding

  serviceLocator.registerLazySingleton<DoctorOnboardingUsecase>(
      () => DoctorOnboardingUsecase(serviceLocator()));

  // bloc
  serviceLocator.registerFactory(() => DoctorOnboardingBloc(serviceLocator()));

  // add hospital
  serviceLocator.registerLazySingleton<AddHospitalUsecase>(
      () => AddHospitalUsecase(serviceLocator()));

  // bloc
  serviceLocator.registerFactory(() => AddHospitalBloc(serviceLocator()));

  // search hospital

  serviceLocator.registerLazySingleton<SearchHospitalUsecase>(
      () => SearchHospitalUsecase(serviceLocator()));

  // bloc
  serviceLocator.registerFactory(() => SearchHospitalBloc(serviceLocator()));

// appointment
  serviceLocator.registerLazySingleton<AppointmentRemoteDataSource>(
      () => AppointmentRemoteDataSourceImpl(client: serviceLocator()));

  serviceLocator.registerLazySingleton<AppointmentRepository>(() =>
      AppointmentRepositoryImpl(
          dataSource: serviceLocator(), networkInfo: serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => AddAppointmentUsecase(serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => EditAppointmentUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => DeleteAppointmentUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => GetAppointmentUseCase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => GetAllAppointmentUseCase(serviceLocator()));

  serviceLocator.registerFactory(() => FetchAppointmentsBloc(serviceLocator()));
  serviceLocator
      .registerFactory(() => FetchAllAppointmentsBloc(serviceLocator()));

  serviceLocator.registerFactory(() =>
      AppointmentBloc(serviceLocator(), serviceLocator(), serviceLocator()));
  // medication
  serviceLocator.registerLazySingleton<MedicationRemoteDataSource>(
      () => MedicationRemoteDataSourceImpl(client: serviceLocator()));

  serviceLocator.registerLazySingleton<MedicationRepository>(() =>
      MedicationRepositoryImpl(
          dataSource: serviceLocator(), networkInfo: serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => GetMedicationsUseCase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => AddMedicationUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => EditMedicationUsecase(serviceLocator()));

  // fetch medication bloc
  serviceLocator.registerFactory(() => FetchMedicationsBloc(serviceLocator()));
  serviceLocator.registerFactory(
      () => MedicationBloc(serviceLocator(), serviceLocator()));

  //chat user
  //bloc
  serviceLocator.registerFactory(
      () => ChatUserBloc(getChatUserUsecase: serviceLocator()));
  serviceLocator.registerFactory(() => ChatHistoryBloc(serviceLocator()));
  serviceLocator.registerFactory(() => SendMessageBloc(serviceLocator()));
  serviceLocator.registerFactory(() => OnlineUserBloc());
  //usecase
  serviceLocator
      .registerLazySingleton(() => GetChatUserUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => GetChatHistoryUsecase(serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => SendMessageUsecase(serviceLocator()));

//repository
  serviceLocator.registerLazySingleton<ChatRepository>(() => ChatRepositoryImpl(
      networkInfo: serviceLocator(), remoteDatasource: serviceLocator()));

  //datasource
  serviceLocator.registerLazySingleton<ChatRemoteDatasource>(
      () => ChatRemoteDatasourceImpl(client: serviceLocator()));

  serviceLocator.registerLazySingleton<HomePageRemoteDataSource>(
      () => HomePageRemoteDataSourceImpl(client: serviceLocator()));

  serviceLocator.registerLazySingleton<HomepageRepository>(() =>
      HomepageRepositoryImpl(
          homePageRemoteDataSource: serviceLocator(),
          networkInfo: serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => GetHomepageInfoUsecase(serviceLocator()));

  serviceLocator.registerFactory(() => GetHomepageBloc(serviceLocator()));

  serviceLocator.registerFactory(() => SearchPatientBloc(serviceLocator()));
  serviceLocator.registerFactory(() => AddPatientDoctorBloc(serviceLocator()));
  serviceLocator.registerFactory(() => AddNewPatientBloc(serviceLocator()));
  serviceLocator.registerFactory(() => PatientNoteBloc(
      addPatientNoteUsecase: serviceLocator(),
      editPatientNoteUsecase: serviceLocator(),
      deletePatientNoteUsecase: serviceLocator()));

  serviceLocator.registerFactory(() => GetPatientNoteBloc(serviceLocator()));

  //usecase
  serviceLocator.registerLazySingleton<AddPatientDoctorUsecase>(
      () => AddPatientDoctorUsecase(patientInfoRepository: serviceLocator()));
  serviceLocator.registerLazySingleton<AddNewPatientUsecase>(
      () => AddNewPatientUsecase(serviceLocator()));
  serviceLocator.registerLazySingleton<SearchPatientUsecase>(
      () => SearchPatientUsecase(patientInfoRepository: serviceLocator()));
  serviceLocator.registerLazySingleton<AddPatientNoteUsecase>(
      () => AddPatientNoteUsecase(serviceLocator()));

  serviceLocator.registerLazySingleton<EditPatientNoteUsecase>(
      () => EditPatientNoteUsecase(serviceLocator()));
  serviceLocator.registerLazySingleton<DeletePatientNoteUsecase>(
      () => DeletePatientNoteUsecase(serviceLocator()));
  serviceLocator.registerLazySingleton<GetPatientNotesUsecase>(
      () => GetPatientNotesUsecase(serviceLocator()));
  // DueDateCalculator
  serviceLocator.registerLazySingleton<ToolsRemoteDataSource>(
      () => ToolsRemoteDataSourceImpl(client: serviceLocator()));

  serviceLocator.registerLazySingleton<ToolsRepository>(() =>
      ToolsRepositoryImpl(
          dueDateCalculatorRemoteDataSource: serviceLocator(),
          networkInfo: serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => GetDueDateUseCase(serviceLocator()));

  serviceLocator.registerFactory(() => GetDueDateBloc(serviceLocator()));

  serviceLocator.registerFactory(() => GetDoctorProfileBloc(serviceLocator()));

  serviceLocator.registerFactory(
      () => GetDoctorProfileUsecase(repository: serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => GetReferencesUseCase(serviceLocator()));

  serviceLocator.registerFactory(() => GetReferencesBloc(serviceLocator()));

  //Notification Injection

  serviceLocator.registerFactory(() => NotificationBloc(
      getNotificationUsecase: serviceLocator(),
      deleteNotificationUsecase: serviceLocator()));
  serviceLocator
      .registerLazySingleton(() => GetNotificationUsecase(serviceLocator()));

  serviceLocator.registerLazySingleton(
      () => GetUpcomingAppointmentUseCase(serviceLocator()));

  serviceLocator.registerFactory(() => FetchUpcomingBlocBloc(serviceLocator()));

  serviceLocator
      .registerLazySingleton(() => DeleteNotificationUsecase(serviceLocator()));

  serviceLocator.registerLazySingleton<NotificationRepository>(() =>
      NotificationRepositoryImpl(
          remoteDatasource: serviceLocator(), networkInfo: serviceLocator()));
  serviceLocator.registerLazySingleton<NotificationRemoteDatasource>(
      () => NotificationRemoteDatasourceImpl(client: serviceLocator()));
  serviceLocator.registerFactory(() => NewNotificationBloc());

  // appointments next 30 days
  serviceLocator.registerLazySingleton(
      () => GetAppointmentsNext30DaysUseCase(serviceLocator()));

  serviceLocator
      .registerFactory(() => GetAppointmentsNext30DaysBloc(serviceLocator()));
  
  // patients next 30 days

  serviceLocator.registerLazySingleton(
      () => GetPatientsNext30DaysUseCase(patientInfoRepository: serviceLocator()));
  
  serviceLocator.registerFactory(() => GetPatientsNext30DaysBlocBloc(serviceLocator()));
}
