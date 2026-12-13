import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/utils/firebase_messaging_config.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_upcoming_appointment.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_all_appointments_bloc/fetch_all_appointments_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_upcoming_bloc/fetch_upcoming_bloc_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/get_appointments_next30_days_bloc/get_appointments_next30_days_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/get_doctor_profile/get_doctor_profile_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/pages/chat_user_listing.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients_next30_days_bloc/get_patients_next30_days_bloc_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/patient_filter_modal.dart';
import 'package:adot_doctor/features/tools/presentation/bloc/get_references/get_references_bloc.dart';

import 'package:adot_doctor/features/homepage/presentation/pages/homepage.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients/get_patients_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients_homepage/get_patients_homepage_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/pages/patient_listing.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/doctor_info.dart';
import 'package:adot_doctor/features/tools/presentation/pages/tools_page.dart';
import 'package:flutter/material.dart';
import 'package:animations/animations.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Skeleton extends StatefulWidget {
  Skeleton({super.key});

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    FirebaseMessagingConfig().initialState(context);
    super.initState();
    searchController.addListener(() {
      context.read<GetPatientsBloc>().add(GetPatientsBlocEvent(GetPatientsParam(
          query: searchController.text, limit: 10, pageNumber: 1)));
    });
    context.read<GetPatientsBloc>().add(GetPatientsBlocEvent(
        GetPatientsParam(query: '', limit: 10, pageNumber: 1)));
    context.read<GetPatientsHomePageBloc>().add(GetPatientsHomePageBlocEvent(
        GetPatientsParam(
            query: '',
            limit: 3,
            pageNumber: 1,
            sortBy: SortChoice.sortValue(SortChoice.dueDate),
            order: "desc")));
    context.read<FetchAllAppointmentsBloc>().add(
        FetchAllAppointmentsBlocEvent(GetAppointmentParams(patientId: '')));
    context.read<GetReferencesBloc>().add(GetReferencesBlocEvent());

    context.read<GetDoctorProfileBloc>().add(GetDoctorProfileBlocEvent());
    context
        .read<FetchUpcomingBlocBloc>()
        .add(FetchUpcomingBloc(GetUpcomingAppointmentParams()));
    context
        .read<GetAppointmentsNext30DaysBloc>()
        .add(GetAppointmentsNext30DaysBlocEvent());
    context.read<GetPatientsNext30DaysBlocBloc>().add(
            GetPatientsNext30DaysEvent(
                GetPatientsParam(query: '', limit: 3, pageNumber: 1)));
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  int _selectedIndex = 0;

  final List<Map<String, dynamic>> navigationItems = [
    {
      'icon': Icons.home,
      'title': 'Home',
      'widget': const HomePage(),
    },
    {
      'icon': Icons.people,
      'title': 'Patients',
      'widget': PatientListing(),
    },
    {
      'icon': Icons.chat,
      'title': 'Chat',
      'widget': ChatListingPage(),
    },
    {
      'image': AppImages.tools,
      'title': 'Tools',
      'widget': const ToolsPage(),
    },
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DoctorInfo(
            enableSearch:
                _selectedIndex != 0 && _selectedIndex != 3 ? true : false,
            searchController: _selectedIndex != 0 && _selectedIndex != 3
                ? searchController
                : null,
          ),
          Expanded(
            flex: 1,
            child: PageTransitionSwitcher(
              transitionBuilder: (child, primaryAnimation, secondaryAnimation) {
                return FadeThroughTransition(
                  animation: primaryAnimation,
                  secondaryAnimation: secondaryAnimation,
                  child: child,
                );
              },
              child: navigationItems.elementAt(_selectedIndex)['widget'],
            ),
          ),
        ],
      ),
      bottomNavigationBar: AnimatedBottomNavigationBar.builder(
        splashColor: Colors.transparent,
        splashRadius: 0,
        itemCount: navigationItems.length,
        tabBuilder: (index, isActive) => Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              if (navigationItems[index].containsKey('image'))
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                    color: isActive ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Image.asset(
                    navigationItems[index]['image'],
                    color: isActive ? ThemeColors.primary : Colors.white,
                    width: 30,
                    height: 30,
                  ),
                ),
              if (navigationItems[index].containsKey('icon'))
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                    color: isActive ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Icon(
                    navigationItems[index]['icon'],
                    color: isActive ? ThemeColors.primary : Colors.white,
                    size: 30,
                  ),
                ),
              const SizedBox(
                height: 5,
              ),
              Text(
                navigationItems[index]['title'],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        height: 80,
        backgroundColor: ThemeColors.primary,
        activeIndex: _selectedIndex,
        gapLocation: GapLocation.none,
        notchSmoothness: NotchSmoothness.softEdge,
        leftCornerRadius: 20,
        rightCornerRadius: 20,
        onTap: _onItemTapped,
      ),
    );
  }
}
