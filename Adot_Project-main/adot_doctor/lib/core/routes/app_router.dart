import 'dart:async';

import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/core/theme/app_theme_data.dart';
import 'package:adot_doctor/core/widgets/skeleton.dart';
import 'package:adot_doctor/features/appointment/presentation/pages/all_appointment_calendar.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/change_password.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/current_affiliation.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/email_enter.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/field_of_speciality.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/login.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/password_reset.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/past_experience.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/verify_otp.dart';
import 'package:adot_doctor/features/notifications/presentation/pages/notification_page.dart';
import 'package:adot_doctor/features/tools/presentation/pages/due_date_calculator_picker_page.dart';
import 'package:adot_doctor/features/tools/presentation/pages/references_page.dart';
import 'package:adot_doctor/features/patient/presentation/pages/existing_patient_adding.dart';
import 'package:adot_doctor/features/patient/presentation/pages/patient_Adding_page.dart';
import 'package:adot_doctor/features/patient/presentation/pages/patient_information_tab.dart';
import 'package:adot_doctor/features/patient/presentation/pages/patient_notes_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter extends StatelessWidget {
  // final AuthenticationLocalDatasource localDatasource;
  late final GoRouter _router;

  AppRouter({
    Key? key,
    // required this.localDatasource,
  }) : super(key: key) {
    _router = GoRouter(
      redirect: ((context, state) => redirector(state)),
      initialLocation: RouteNames.loginRoute,
      routes: routes,
    );
  }

  FutureOr<String?> redirector(GoRouterState state) {
    if (UserSimplePrefernce.getToken() == null ||
        UserSimplePrefernce.getToken() == "") {
      return getAuthenticationRouteName(state.matchedLocation);
    } else if (state.matchedLocation == RouteNames.loginRoute) {
      return RouteNames.homeRoute;
    }
    return null;
  }

  final routes = <GoRoute>[
    GoRoute(
      path: RouteNames.homeRoute,
      builder: (BuildContext context, GoRouterState state) => Skeleton(),
    ),
    GoRoute(
      path: RouteNames.loginRoute,
      builder: (BuildContext context, GoRouterState state) => Login(),
    ),
    GoRoute(
      path: RouteNames.patientRoute,
      builder: (BuildContext context, GoRouterState state) =>
          PatientInformationTab(
        extra: state.extra as GeneralPatientInformationExtra,
      ),
    ),
    GoRoute(
      path: RouteNames.currentAffiliationRoute,
      builder: (BuildContext context, GoRouterState state) =>
          CurrentAffiliation(
        extra: state.extra as CurrentAffiliationExtra,
      ),
    ),
    GoRoute(
      path: RouteNames.pastExperienceRoute,
      builder: (BuildContext context, GoRouterState state) => PastExperience(
        extra: state.extra as PastExperienceExtra,
      ),
    ),
    GoRoute(
      path: RouteNames.fieldOfSpeciality,
      builder: (BuildContext context, GoRouterState state) =>
          FieldOfSpeciality(),
    ),
    GoRoute(
      path: RouteNames.resetPasswordRoute,
      builder: (BuildContext context, GoRouterState state) => PasswordReset(
        extra: state.extra as PasswordResetExtra,
      ),
    ),
    GoRoute(
      path: RouteNames.resetPasswordRoute,
      builder: (BuildContext context, GoRouterState state) => PasswordReset(
        extra: state.extra as PasswordResetExtra,
      ),
    ),
    GoRoute(
      path: RouteNames.emailEnterRoute,
      builder: (BuildContext context, GoRouterState state) => EmailEnter(),
    ),
    GoRoute(
      path: RouteNames.addNewPatient,
      builder: (BuildContext context, GoRouterState state) =>
          PatientAddingPage(),
    ),
    GoRoute(
      path: RouteNames.existingPatient,
      builder: (BuildContext context, GoRouterState state) =>
          ExistingPatientAddingPage(phoneNumber: state.extra as String),
    ),
    GoRoute(
      path: RouteNames.verifyOtpPasswordRoute,
      builder: (BuildContext context, GoRouterState state) => VerifyOTPPage(
        extra: state.extra as VerifyOtpExtra,
      ),
    ),
    GoRoute(
      path: RouteNames.changePasswordRoute,
      builder: (BuildContext context, GoRouterState state) =>
          PasswordChange(extra: state.extra as PasswordChangeExtra),
    ),
    GoRoute(
      path: RouteNames.dueDateCalculator,
      builder: (BuildContext context, GoRouterState state) =>
          DueDateCalculatorPickerPage(),
    ),
    GoRoute(
      path: RouteNames.referencesRoute,
      builder: (BuildContext context, GoRouterState state) => ReferencesPage(),
    ),
    GoRoute(
      path: RouteNames.allAppointmentsRoute,
      builder: (BuildContext context, GoRouterState state) =>
          AllAppointmentCalendar(),
    ),
    GoRoute(
      path: RouteNames.notificationRoute,
      builder: (BuildContext context, GoRouterState state) =>
          NotificationPage(),
    ),
    GoRoute(
        path: RouteNames.patientNotesRoute,
        builder: (BuildContext context, GoRouterState state) =>
            PatientNotesPage(
              patientId: state.extra as String,
            )),
  ];
  @override
  Widget build(BuildContext context) => MaterialApp.router(
        theme: appThemeData(context),
        debugShowCheckedModeBanner: false,
        routeInformationProvider: _router.routeInformationProvider,
        routeInformationParser: _router.routeInformationParser,
        routerDelegate: _router.routerDelegate,
      );
}

String getAuthenticationRouteName(String route) {
  return switch (route) {
    RouteNames.loginRoute => RouteNames.loginRoute,
    RouteNames.currentAffiliationRoute => RouteNames.currentAffiliationRoute,
    RouteNames.fieldOfSpeciality => RouteNames.fieldOfSpeciality,
    RouteNames.pastExperienceRoute => RouteNames.pastExperienceRoute,
    RouteNames.changePasswordRoute => RouteNames.changePasswordRoute,
    RouteNames.resetPasswordRoute => RouteNames.resetPasswordRoute,
    RouteNames.verifyOtpPasswordRoute => RouteNames.verifyOtpPasswordRoute,
    RouteNames.emailEnterRoute => RouteNames.emailEnterRoute,
    _ => RouteNames.loginRoute
  };
}
