import 'package:adot_mobile/core/utils/firebase_messaging_config.dart';
import 'package:adot_mobile/features/chat/presentation/pages/chat_page.dart';
import 'package:adot_mobile/features/chat_doctor/presentation/pages/chatting_page.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/contractions/contractions_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/bloc/did_you_know_previous_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/did_you_know_first/did_you_know_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/pregnancy_data/pregnancy_data_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/todays_insight_homepage/todays_insight_homepage_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/pages/HomePage.dart';
import 'package:adot_mobile/features/doctor_request/domain/entity/doctor_entity.dart';
import 'package:adot_mobile/features/doctor_request/presentation/bloc/get_doctors/get_doctors_bloc_bloc.dart';
import 'package:adot_mobile/features/doctor_request/presentation/pages/doctor_request_dialog.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/discover_insights_bloc/discover_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/recent_topics/recent_topics_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/saved_insights/saved_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/todays_insights/todays_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/pages/insights_main_page.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz_category/quiz_category_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/pages/appointment_calendar.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/setting_bloc/setting_bloc.dart';
import 'package:animations/animations.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:adot_mobile/features/doctor_request/presentation/pages/doctor_information.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Skeleton extends StatefulWidget {
  Skeleton({super.key});

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton> {
  @override
  void initState() {
    super.initState();
    FirebaseMessagingConfig().initialState(context);
    context.read<QuizCategoryBloc>().add(GetQuizCategoryEvent());
    context.read<SettingBloc>().add(GetSettingEvent());
    context.read<PregnancyDataBloc>().add(GetPregnancyDataEvent());
    context.read<TodaysInsightHomepageBloc>().add(GetTodaysInsightHomepage());
    context.read<RecentTopicsBloc>().add(LoadRecentTopicsEvent());
    context
        .read<DiscoverInsightsBloc>()
        .add(DiscoverInsightsGetCategoriesEvent());
    context.read<SavedInsightsBloc>().add(GetSavedInsightsEvent());
    context.read<TodaysInsightsBloc>().add(GetTodaysInsightsEvent());
    context.read<FetchMedicationsBloc>().add(FetchMedicationsBlocEvent());
    context.read<FetchAppointmentsBloc>().add(FetchAppointmentsBlocEvent());
    context.read<DidYouKnowBloc>().add(DidYouKnowEventLoad());
    context.read<DidYouKnowPreviousBloc>().add(DidYouKnowEventByCurrentDay());
    context.read<ContractionsBloc>().add(InitalizeContractionsEvent());
    context.read<GetDoctorsBlocBloc>().add(GetDoctorsEvent());
  }

  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _widgetOptions = <Widget>[
      HomePage(goToSettings: () => _onItemTapped(2)),
      InsightsMainPage(),
      AppointmentCalendar(),
      ChattingPage(),
    ];

    return BlocListener<GetDoctorsBlocBloc, GetDoctorsBlocState>(
        listener: (context, state) {
          if (state is GetDoctorsBlocLoaded) {
            if (state.doctors.isNotEmpty && state.doctors.first.requestStatus) {
              showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return DoctorRequestDialog(
                      doctorEntity: state.doctors.first,
                    );
                  });
            }
          }
        },
        child: Scaffold(
          body: Center(
              child: PageTransitionSwitcher(
            transitionBuilder: (child, primaryAnimation, secondaryAnimation) {
              return FadeThroughTransition(
                animation: primaryAnimation,
                secondaryAnimation: secondaryAnimation,
                child: child,
              );
            },
            child: _widgetOptions.elementAt(_selectedIndex),
          )),
          bottomNavigationBar: BottomNavigationBar(
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'home'.tr(),
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.article),
                label: 'insights'.tr(),
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.calendar_month),
                label: 'calendar'.tr(),
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.chat_bubble),
                label: 'Chat',
              ),
            ],
            currentIndex: _selectedIndex,
            selectedItemColor: const Color.fromRGBO(174, 112, 159, 1),
            showSelectedLabels: true,
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            unselectedItemColor: Colors.black45,
            onTap: _onItemTapped,
          ),
        ));
  }
}
