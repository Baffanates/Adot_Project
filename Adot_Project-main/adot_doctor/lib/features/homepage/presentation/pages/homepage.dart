import 'dart:math';

import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/core/shimmers/custom_shimmer.dart';
import 'package:adot_doctor/core/shimmers/patient_listing_shimmer.dart';
import 'package:adot_doctor/core/widgets/loading_error.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_upcoming_appointment.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_all_appointments_bloc/fetch_all_appointments_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_upcoming_bloc/fetch_upcoming_bloc_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/get_appointments_next30_days_bloc/get_appointments_next30_days_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/get_doctor_profile/get_doctor_profile_bloc.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients_next30_days_bloc/get_patients_next30_days_bloc_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/patient_filter_modal.dart';
import 'package:adot_doctor/features/tools/presentation/bloc/get_references/get_references_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients_homepage/get_patients_homepage_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/patient_tile.dart';
import 'package:intl/intl.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<GetPatientsHomePageBloc>().add(
            GetPatientsHomePageBlocEvent(GetPatientsParam(
                query: '',
                limit: 3,
                pageNumber: 1,
                sortBy: SortChoice.sortValue(SortChoice.dueDate),
                order: "desc")));
        context.read<FetchAllAppointmentsBloc>().add(
            FetchAllAppointmentsBlocEvent(GetAppointmentParams(patientId: '')));

        context.read<GetDoctorProfileBloc>().add(GetDoctorProfileBlocEvent());
        context.read<GetReferencesBloc>().add(GetReferencesBlocEvent());
        context
            .read<FetchUpcomingBlocBloc>()
            .add(FetchUpcomingBloc(GetUpcomingAppointmentParams()));
        context
            .read<GetAppointmentsNext30DaysBloc>()
            .add(GetAppointmentsNext30DaysBlocEvent());

        context.read<GetPatientsNext30DaysBlocBloc>().add(
            GetPatientsNext30DaysEvent(
                GetPatientsParam(query: '', limit: 3, pageNumber: 1)));
      },
      child: Scaffold(
        body: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Current Stats",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF334155),
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Wrap(
                      spacing: 5,
                      runSpacing: 10,
                      children: [
                        BlocBuilder<GetPatientsHomePageBloc,
                            GetPatientsHomePageState>(
                          builder: (context, state) {
                            if (state is GetPatientsHomePageLoading) {
                              return CustomShimmer(
                                borderRadius: 16,
                                width: 150,
                                height: 100,
                              );
                            }
                            if (state is GetPatientsHomePageLoaded) {
                              return HomePageCard(
                                count: state.patientsListEntity.count,
                                name: "Patients",
                                image: AppImages.patientsIcon,
                              );
                            }
                            return Container();
                          },
                        ),
                        BlocBuilder<FetchAllAppointmentsBloc,
                            FetchAllAppointmentsState>(
                          builder: (context, state) {
                            if (state is FetchAllAppointmentsLoading) {
                              return CustomShimmer(
                                borderRadius: 16,
                                width: 150,
                                height: 100,
                              );
                            }
                            if (state is FetchAllAppointmentsSuccess) {
                              return GestureDetector(
                                onTap: () {
                                  context.push(RouteNames.allAppointmentsRoute);
                                },
                                child: HomePageCard(
                                  count: state.entity.count,
                                  name: "Appointments",
                                  image: AppImages.appointmentsIcon,
                                ),
                              );
                            }
                            return Container();
                          },
                        ),
                        BlocBuilder<GetAppointmentsNext30DaysBloc,
                            GetAppointmentsNext30DaysState>(
                          builder: (context, state) {
                            if (state is GetAppointmentsNext30DaysLoading) {
                              return CustomShimmer(
                                borderRadius: 16,
                                width: 150,
                                height: 100,
                              );
                            }
                            if (state is GetAppointmentsNext30DaysLoaded) {
                              return GestureDetector(
                                onTap: () {
                                  // context.push(RouteNames.allAppointmentsRoute);
                                },
                                child: HomePageCard(
                                  count: state.appointmentEntity.count,
                                  name: "Appointments for next 30 days",
                                  image: AppImages.appointmentsIcon,
                                ),
                              );
                            }
                            return Container();
                          },
                        ),
                        BlocBuilder<GetPatientsNext30DaysBlocBloc,
                            GetPatientsNext30DaysBlocState>(
                          builder: (context, state) {
                            if (state is GetPatientsNext30DaysBlocLoading) {
                              return CustomShimmer(
                                borderRadius: 16,
                                width: 150,
                                height: 100,
                              );
                            }
                            if (state is GetPatientsNext30DaysBlocLoaded) {
                              return GestureDetector(
                                onTap: () {
                                  // context.push(RouteNames.allAppointmentsRoute);
                                },
                                child: HomePageCard(
                                  count: state.patientsListEntity.patients.length,
                                  name: "Patients giving birth next 30 days",
                                  image: AppImages.patientsIcon,
                                ),
                              );
                            }
                            return Container();
                          },
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    BlocBuilder<FetchUpcomingBlocBloc, FetchUpcomingBlocState>(
                      builder: (context, state) {
                        if (state is FetchUpcomingBlocSuccess) {
                          return ListTile(
                            contentPadding: const EdgeInsets.all(10),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            tileColor: const Color(0xFFEDFAEE),
                            title: Text("Upcoming Appointment",
                                style: GoogleFonts.inter(
                                    color: ThemeColors.coolGray700,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500)),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(state.entity.title,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                    style: GoogleFonts.inter(
                                        color: ThemeColors.coolGray600,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400)),
                                const SizedBox(
                                  height: 10,
                                ),
                              ],
                            ),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                    DateFormat("hh:mm a")
                                        .format(state.entity.date),
                                    style: GoogleFonts.inter(
                                        color: ThemeColors.coolGray600,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w400)),
                                GestureDetector(
                                  onTap: () {
                                    context
                                        .push(RouteNames.allAppointmentsRoute);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                        color: const Color(0xFF5B7F65),
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    child: Text(
                                      "See More",
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          );
                        }
                        return CustomShimmer(
                          borderRadius: 16,
                          width: MediaQuery.of(context).size.width,
                          height: 100,
                        );
                      },
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    BlocBuilder<GetReferencesBloc, GetReferencesState>(
                      builder: (context, state) {
                        if (state is GetReferencesLoaded &&
                            state.references.isNotEmpty) {
                          return ListTile(
                            contentPadding: const EdgeInsets.all(10),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            tileColor: const Color(0xFFEDF2FA),
                            title: Text(state.references.first.title,
                                style: GoogleFonts.inter(
                                    color: ThemeColors.coolGray700,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500)),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(state.references.first.description,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                    style: GoogleFonts.inter(
                                        color: ThemeColors.coolGray600,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400)),
                                const SizedBox(
                                  height: 10,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    context.push(RouteNames.referencesRoute);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                        color: const Color(0xFF5B6A7F),
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    child: Text(
                                      "Read More",
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                            trailing: Container(
                              width: 60,
                              height: 60,
                              child: Image.network(
                                  state.references.first.thumbnailImage),
                            ),
                          );
                        }
                        return CustomShimmer(
                          borderRadius: 16,
                          width: MediaQuery.of(context).size.width,
                          height: 100,
                        );
                      },
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    BlocBuilder<GetPatientsHomePageBloc,
                        GetPatientsHomePageState>(
                      builder: (context, state) {
                        if (state is GetPatientsHomePageLoading) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Your Patients",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF334155),
                                  fontSize: 18,
                                ),
                              ),
                              PatientListingShimmer(
                                count: 2,
                              )
                            ],
                          );
                        }
                        if (state is GetPatientsHomePageLoaded) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Your patients",
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF334155),
                                      fontSize: 18,
                                    ),
                                  ),
                                  // Container(
                                  //   padding: const EdgeInsets.all(6),
                                  //   decoration: BoxDecoration(
                                  //       border:
                                  //           Border.all(color: ThemeColors.primary),
                                  //       borderRadius: BorderRadius.circular(20)),
                                  //   child: Text(
                                  //     "See More",
                                  //     style: GoogleFonts.inter(
                                  //       color: const Color(0xFF5B6A7F),
                                  //       fontSize: 13,
                                  //     ),
                                  //   ),
                                  // )
                                ],
                              ),
                              ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: min(3,
                                      state.patientsListEntity.patients.length),
                                  itemBuilder: (context, index) {
                                    return PatientTile(state
                                        .patientsListEntity.patients[index]);
                                  }),
                            ],
                          );
                        }
                        return Container();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePageCard extends StatelessWidget {
  int count;
  String name;
  String image;
  HomePageCard({
    required this.count,
    required this.name,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Container(
        width: 150,
        margin: EdgeInsets.only(right: size.width * 0.02),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color(0xFFFAFAFA),
        ),
        child: Column(
          children: [
            Container(
                width: 50,
                height: 50,
                margin: const EdgeInsets.only(bottom: 5),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: ThemeColors.lightPrimary,
                    borderRadius: BorderRadius.circular(100)),
                child: Image.asset(image)),
            Text(
              count.toString(),
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF4B5563),
              ),
            ),
            Text(
              name,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF6B7280),
              ),
            ),
          ],
        ));
  }
}
