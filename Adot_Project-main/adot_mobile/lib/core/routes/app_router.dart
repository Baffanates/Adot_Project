import 'dart:async';

import 'package:adot_mobile/core/pages/skeleton.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/core/theme/app_theme_data.dart';
import 'package:adot_mobile/features/authentication/presentation/pages/login/forgot_password_page.dart';
import 'package:adot_mobile/features/authentication/presentation/pages/login/login_page.dart';
import 'package:adot_mobile/features/authentication/presentation/pages/login/reset_password_page.dart';
import 'package:adot_mobile/features/authentication/presentation/pages/privacy_policy.dart';
import 'package:adot_mobile/features/authentication/presentation/pages/sign_up/additional_vitals_page.dart';
import 'package:adot_mobile/features/authentication/presentation/pages/sign_up/otp_page.dart';
import 'package:adot_mobile/features/authentication/presentation/pages/sign_up/sign_up_page.dart';
import 'package:adot_mobile/features/authentication/presentation/pages/terms_and_conditions.dart';
import 'package:adot_mobile/features/chat/presentation/pages/chat_page.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/pages/contraction_timer_page.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/pages/contraction_timers_list.dart';
import 'package:adot_mobile/features/doctor_request/presentation/pages/doctor_information.dart';
import 'package:adot_mobile/features/insight/presentation/extras/insight_route_extra.dart';
import 'package:adot_mobile/features/insight/presentation/extras/single_insight_route_extra.dart';
import 'package:adot_mobile/features/insight/presentation/pages/discover_insight.dart';
import 'package:adot_mobile/features/insight/presentation/pages/insights.dart';
import 'package:adot_mobile/features/insight/presentation/pages/insights_main_page.dart';
import 'package:adot_mobile/features/insight/presentation/pages/single_insight.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/presentation/pages/journal_initial_page.dart';
import 'package:adot_mobile/features/journaling/presentation/pages/journal_list_page.dart';
import 'package:adot_mobile/features/journaling/presentation/pages/journaling_page.dart';
import 'package:adot_mobile/features/journaling/presentation/pages/single_journal_page.dart';
import 'package:adot_mobile/features/kick_counter/presentation/page/kick_counter_page.dart';
import 'package:adot_mobile/features/notifications/presentation/pages/notification_page.dart';
import 'package:adot_mobile/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:adot_mobile/features/quiz/presentation/pages/quiz_intro_page.dart';
import 'package:adot_mobile/features/quiz/presentation/pages/quiz_page.dart';
import 'package:adot_mobile/features/quiz/presentation/pages/quiz_score_page.dart';
import 'package:adot_mobile/features/reminder/domain/entity/appointment_entity.dart';
import 'package:adot_mobile/features/reminder/domain/entity/medication_entity.dart';
import 'package:adot_mobile/features/reminder/presentation/pages/appointment_calendar.dart';
import 'package:adot_mobile/features/reminder/presentation/pages/appointment_page.dart';
import 'package:adot_mobile/features/reminder/presentation/pages/medication_page.dart';
import 'package:adot_mobile/features/reminder/presentation/pages/reminder_page.dart';
import 'package:adot_mobile/features/settings/presentation/pages/about_page.dart';
import 'package:adot_mobile/features/settings/presentation/pages/emergency_contacts.dart';
import 'package:adot_mobile/features/settings/presentation/pages/feedback_page.dart';
import 'package:adot_mobile/features/vitals/presentation/pages/blood_pressure_page.dart';
import 'package:adot_mobile/features/vitals/presentation/pages/sugar_level_page.dart';
import 'package:adot_mobile/features/vitals/presentation/pages/vitals_page.dart';
import 'package:adot_mobile/features/settings/presentation/pages/account_settings.dart';
import 'package:adot_mobile/features/settings/presentation/pages/change_password_page.dart';
import 'package:adot_mobile/features/settings/presentation/pages/settings_page.dart';
import 'package:adot_mobile/features/vitals/presentation/pages/weight_page.dart';
import 'package:app_links/app_links.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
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
      initialLocation: RouteNames.onboardingRoute,
      routes: routes,
      observers: [GoRouterObserver(analytics: FirebaseAnalytics.instance)],
    );
    final _appLinks = AppLinks(); // AppLinks is singleton

    _appLinks.uriLinkStream.listen((uri) {
      UserSimplePrefernce.setInsightIdForDeeplink(uri.pathSegments.last);
      _router.push(RouteNames.homePageRoute);
    });
  }

  FutureOr<String?> redirector(GoRouterState state) {
    if (UserSimplePrefernce.getOnBoardingStatus() == null ||
        UserSimplePrefernce.getOnBoardingStatus() == false) {
      return RouteNames.onboardingRoute;
    } else if (UserSimplePrefernce.getToken() == null ||
        UserSimplePrefernce.getToken() == '' ||
        UserSimplePrefernce.getUserId() == null ||
        UserSimplePrefernce.getUserId() == '') {
      return getAuthenticationRouteName(state.matchedLocation);
    } else if ((state.matchedLocation == RouteNames.onboardingRoute) &&
        (UserSimplePrefernce.getVitalsEntered() == null ||
            UserSimplePrefernce.getVitalsEntered() == false)) {
      return RouteNames.additionalVitalsRoute;
    } else if (UserSimplePrefernce.getInsightIdForDeeplink() != null &&
        UserSimplePrefernce.getInsightIdForDeeplink() != '') {
      return RouteNames.singleInsightRoute;
    } else if (state.matchedLocation == RouteNames.onboardingRoute) {
      return RouteNames.homePageRoute;
    }
    return null;
  }

  final routes = <GoRoute>[
    GoRoute(
      path: RouteNames.signupRoute,
      builder: (BuildContext context, GoRouterState state) =>
          const SignUpPage(),
    ),
    GoRoute(
      path: RouteNames.loginRoute,
      builder: (BuildContext context, GoRouterState state) => const LoginPage(),
    ),
    GoRoute(
      path: RouteNames.otpRoute,
      builder: (BuildContext context, GoRouterState state) => OtpPage(
        extra: state.extra as OtpPageExtra,
      ),
    ),
    GoRoute(
      path: RouteNames.additionalVitalsRoute,
      builder: (BuildContext context, GoRouterState state) =>
          const AdditionalVitalsPage(),
    ),
    GoRoute(
      path: RouteNames.resetPasswordRoute,
      builder: (BuildContext context, GoRouterState state) =>
          ResetPasswordPage(extra: state.extra as ResetPasswordExtra),
    ),
    GoRoute(
      path: RouteNames.forgotPasswordRoute,
      builder: (BuildContext context, GoRouterState state) =>
          const ForgotPasswordPage(),
    ),
    GoRoute(
      path: RouteNames.discoverInsight,
      builder: (BuildContext context, GoRouterState state) =>
          const DiscoverInsight(),
    ),
    GoRoute(
      path: RouteNames.insightsRoute,
      builder: (BuildContext context, GoRouterState state) => Insights(
        extra: state.extra as InsightRouteExtra,
      ),
    ),
    GoRoute(
        path: RouteNames.singleInsightRoute,
        builder: (BuildContext context, GoRouterState state) {
          late SingleInsightRouteExtra sextra;
          if (state.extra == null) {
            sextra = SingleInsightRouteExtra(
                UserSimplePrefernce.getInsightIdForDeeplink()!);
          } else {
            sextra = state.extra as SingleInsightRouteExtra;
          }
          return SingleInsight(extra: sextra);
        }),
    GoRoute(
        path: RouteNames.insightsMainPageRoute,
        builder: (BuildContext context, GoRouterState state) =>
            const InsightsMainPage()),
    GoRoute(
        path: RouteNames.vitalsPageRoute,
        builder: (BuildContext context, GoRouterState state) => VitalsPage()),
    GoRoute(
        path: RouteNames.weightRoute,
        builder: (BuildContext context, GoRouterState state) => WeightPage()),
    GoRoute(
        path: RouteNames.sugarLevelRoute,
        builder: (BuildContext context, GoRouterState state) =>
            SugarLevelPage()),
    GoRoute(
        path: RouteNames.bloodPressureRoute,
        builder: (BuildContext context, GoRouterState state) =>
            BloodPressurePage()),
    GoRoute(
        path: RouteNames.contractionTimerRoute,
        builder: (BuildContext context, GoRouterState state) =>
            const ContractionTimerPage()),
    GoRoute(
        path: RouteNames.homePageRoute,
        builder: (BuildContext context, GoRouterState state) => Skeleton()),
    GoRoute(
        path: RouteNames.contractionTimerListRoute,
        builder: (BuildContext context, GoRouterState state) =>
            const ContractionTimersListPage()),
    GoRoute(
        path: RouteNames.kickCounterRoute,
        builder: (BuildContext context, GoRouterState state) =>
            const KickCounterPage()),
    GoRoute(
        path: RouteNames.emergencyContactsRoute,
        builder: (BuildContext context, GoRouterState state) =>
            EmergencyContacts()),
    GoRoute(
        path: RouteNames.changePasswordPageRoute,
        builder: (BuildContext context, GoRouterState state) =>
            const ChangePasswordPage()),
    GoRoute(
        path: RouteNames.accountSettingsRoute,
        builder: (BuildContext context, GoRouterState state) =>
            AccountSettings()),
    GoRoute(
        path: RouteNames.settingsPageRoute,
        builder: (BuildContext context, GoRouterState state) => SettingsPage()),
    GoRoute(
        path: RouteNames.writeJournal,
        builder: (BuildContext context, GoRouterState state) =>
            const JournalPage()),
    GoRoute(
        path: RouteNames.journal,
        builder: (BuildContext context, GoRouterState state) =>
            const JournalInitialPage()),
    GoRoute(
        path: RouteNames.onboardingRoute,
        builder: (BuildContext context, GoRouterState state) =>
            const OnboardingPage()),
    GoRoute(
        path: RouteNames.journalListRoute,
        builder: (BuildContext context, GoRouterState state) =>
            const JournalListPage()),
    GoRoute(
        path: RouteNames.singleJouralRoute,
        builder: (BuildContext context, GoRouterState state) =>
            SingleJournalPage(journal: state.extra as JournalEntity)),
    GoRoute(
        path: RouteNames.termsAndConditionsRoute,
        builder: (BuildContext context, GoRouterState state) =>
            const TermsAndConditionsPage()),
    GoRoute(
        path: RouteNames.privacyPolicyRoute,
        builder: (BuildContext context, GoRouterState state) =>
            PrivacyPolicyWidget()),
    GoRoute(
        path: RouteNames.chatRoute,
        builder: (BuildContext context, GoRouterState state) => ChatPage()),
    GoRoute(
        path: RouteNames.aboutPageRoute,
        builder: (BuildContext context, GoRouterState state) => AboutPage()),
    GoRoute(
        path: RouteNames.appointmentCalendar,
        builder: (BuildContext context, GoRouterState state) =>
            AppointmentCalendar()),
    GoRoute(
      path: RouteNames.notificationRoute,
      builder: (BuildContext context, GoRouterState state) =>
          NotificationPage(),
    ),
    GoRoute(
      path: RouteNames.medicationRoute,
      builder: (BuildContext context, GoRouterState state) => MedicationPage(
        medicationEntity: state.extra as MedicationEntity,
      ),
    ),
    GoRoute(
      path: RouteNames.appointmentRoute,
      builder: (BuildContext context, GoRouterState state) => AppointmentPage(
        appointmentEntity: state.extra as AppointmentEntity,
      ),
    ),
    GoRoute(
      path: RouteNames.feedbackRoute,
      builder: (BuildContext context, GoRouterState state) => FeedbackPage(),
    ),
    GoRoute(
        path: RouteNames.reminderRoute,
        builder: (BuildContext context, GoRouterState state) => ReminderPage()),
    GoRoute(
        path: RouteNames.quizIntroRoute,
        builder: (BuildContext context, GoRouterState state) => QuizIntroPage(
              params: QuizParams(topicId: state.extra as String),
            )),
    GoRoute(
        path: RouteNames.quizScoreRoute,
        builder: (BuildContext context, GoRouterState state) => QuizScorePage(
              extra: state.extra as QuizScoreExtra,
            )),
    GoRoute(
      path: RouteNames.quizRoute,
      builder: (BuildContext context, GoRouterState state) => QuizPage(),
    ),
  ];

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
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
    RouteNames.forgotPasswordRoute => RouteNames.forgotPasswordRoute,
    RouteNames.otpRoute => RouteNames.otpRoute,
    RouteNames.additionalVitalsRoute => RouteNames.additionalVitalsRoute,
    RouteNames.resetPasswordRoute => RouteNames.resetPasswordRoute,
    RouteNames.termsAndConditionsRoute => RouteNames.termsAndConditionsRoute,
    RouteNames.privacyPolicyRoute => RouteNames.privacyPolicyRoute,
    _ => RouteNames.signupRoute
  };
}

class GoRouterObserver extends NavigatorObserver {
  final FirebaseAnalytics analytics;

  GoRouterObserver({required this.analytics});

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    analytics.setAnalyticsCollectionEnabled(true);
    analytics.setCurrentScreen(screenName: route.settings.name);
  }
}
