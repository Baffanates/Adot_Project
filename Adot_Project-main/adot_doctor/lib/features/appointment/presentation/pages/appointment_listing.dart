import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/shimmers/medications_shimmer.dart';
import 'package:adot_doctor/core/widgets/loading_error.dart';
import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/appointment_bloc/appointment_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/pages/add_appointment_page.dart';
import 'package:adot_doctor/features/appointment/presentation/widgets/appointment_checklist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AppointmentListing extends StatefulWidget {
  String patientId;
  AppointmentListing({super.key, required this.patientId});

  @override
  State<AppointmentListing> createState() => _AppointmentListingState();
}

class _AppointmentListingState extends State<AppointmentListing> {
  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<FetchAppointmentsBloc>().add(FetchNextAppointmentsEvent());
    }
  }

  String filter = "all";

  ScrollController _scrollController = ScrollController();

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    return currentScroll >= (maxScroll * 0.95);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: ThemeColors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        onPressed: () {
          showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (builder) {
                return AddAppointmentPage(
                  patientId: widget.patientId,
                );
              });
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<FetchAppointmentsBloc>().add(FetchAppointmentsBlocEvent(
              GetAppointmentParams(patientId: widget.patientId)));
        },
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          child: BlocBuilder<FetchAppointmentsBloc, FetchAppointmentsState>(
            builder: (context, state) {
              if (state is FetchAppointmentsSuccess) {
                return Column(
                  children: [
                    const SizedBox(
                      width: 20,
                    ),
                    Row(
                      children: [
                        GestureDetector(
                            onTap: () {
                              context.read<FetchAppointmentsBloc>().add(
                                  FetchAppointmentsBlocEvent(
                                      GetAppointmentParams(
                                          patientId: widget.patientId,
                                          filter: "all")));
                              setState(() {
                                filter = "all";
                              });
                            },
                            child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    border:
                                        Border.all(color: ThemeColors.primary),
                                    color: filter == "all"
                                        ? ThemeColors.lightPrimary
                                        : Colors.transparent),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 18),
                                child: Text(
                                  "All",
                                  style: GoogleFonts.inter(
                                      color: ThemeColors.primary),
                                ))),
                        const SizedBox(
                          width: 10,
                        ),
                        GestureDetector(
                            onTap: () {
                              context.read<FetchAppointmentsBloc>().add(
                                  FetchAppointmentsBlocEvent(
                                      GetAppointmentParams(
                                          patientId: widget.patientId,
                                          filter: "upcoming")));
                              setState(() {
                                filter = "upcoming";
                              });
                            },
                            child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    border:
                                        Border.all(color: ThemeColors.primary),
                                    color: filter == "upcoming"
                                        ? ThemeColors.lightPrimary
                                        : Colors.transparent),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 18),
                                child: Text(
                                  "Upcoming",
                                  style: GoogleFonts.inter(
                                      color: ThemeColors.primary),
                                ))),
                      ],
                    ),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: state.events.length + 1,
                      itemBuilder: (BuildContext context, int index) {
                        if (index == state.events.length &&
                            state.events.length >= 10) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: SizedBox(
                                height: 30,
                                width: 30,
                                child: CircularProgressIndicator(),
                              ),
                            ),
                          );
                        } else if (index < state.events.length) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: ExpansionTile(
                                collapsedIconColor: ThemeColors.coolGray400,
                                iconColor: ThemeColors.coolGray400,
                                childrenPadding: const EdgeInsets.all(10),
                                backgroundColor: const Color(0xFFF9FAFB),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                                title: Text(
                                  state.events[index].title,
                                  style: GoogleFonts.inter(
                                    color: ThemeColors.coolGray700,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15,
                                  ),
                                ),
                                subtitle: Text(
                                  state.events[index].description,
                                  style: GoogleFonts.inter(
                                    color: ThemeColors.coolGray400,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 13,
                                  ),
                                ),
                                expandedCrossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10.0),
                                    child: Text(
                                      "Checklists",
                                      style: GoogleFonts.inter(
                                        color: ThemeColors.coolGray700,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  ConstrainedBox(
                                      constraints:
                                          const BoxConstraints(maxHeight: 200),
                                      child: ListView.builder(
                                          shrinkWrap: true,
                                          scrollDirection: Axis.vertical,
                                          itemCount: state
                                              .events[index].checklist.length,
                                          itemBuilder: (context, i) {
                                            return AppointmentChecklist(
                                              widget: Checkbox(
                                                  activeColor:
                                                      ThemeColors.primary,
                                                  checkColor: Colors.white,
                                                  value: state.events[index]
                                                      .checklist[i].completed,
                                                  onChanged: (val) {
                                                    setState(() {
                                                      state
                                                          .events[index]
                                                          .checklist[i]
                                                          .completed = val!;
                                                    });

                                                    AppointmentEntity
                                                        appointmentEntity =
                                                        state.events[index];
                                                    context
                                                        .read<AppointmentBloc>()
                                                        .add(EditAppointmentBlocEvent(
                                                            AppointmentParams(
                                                          id: appointmentEntity
                                                              .id,
                                                          title:
                                                              appointmentEntity
                                                                  .title,
                                                          description:
                                                              appointmentEntity
                                                                  .description,
                                                          date:
                                                              appointmentEntity
                                                                  .date,
                                                          time:
                                                              appointmentEntity
                                                                  .time,
                                                          frequency:
                                                              appointmentEntity
                                                                  .frequency,
                                                          reminder:
                                                              appointmentEntity
                                                                  .reminder,
                                                          checklist:
                                                              appointmentEntity
                                                                  .checklist,
                                                          endDate:
                                                              appointmentEntity
                                                                  .endDate,
                                                          patientId:
                                                              widget.patientId,
                                                        )));
                                                  }),
                                              enabled: false,
                                              checklistItem: state
                                                  .events[index].checklist[i],
                                            );
                                          })),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          state.events[index].frequency,
                                          style: GoogleFonts.inter(
                                            color: ThemeColors.coolGray400,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 13,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 20,
                                        ),
                                        Text(
                                          DateFormat.yMMMd()
                                              .format(state.events[index].date),
                                          style: GoogleFonts.inter(
                                            color: ThemeColors.coolGray400,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 13,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 20,
                                        ),
                                        Text(
                                          DateFormat("hh:mm a")
                                              .format(state.events[index].time),
                                          style: GoogleFonts.inter(
                                            color: ThemeColors.coolGray400,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 13,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 15,
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            showModalBottomSheet(
                                                context: context,
                                                isScrollControlled: true,
                                                builder: (builder) {
                                                  return AddAppointmentPage(
                                                    appointmentEntity:
                                                        state.events[index],
                                                    patientId: widget.patientId,
                                                  );
                                                });
                                          },
                                          icon: const Icon(
                                            Icons.edit,
                                            color: ThemeColors.coolGray400,
                                            size: 20,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ]),
                          );
                        }
                        return Container();
                      },
                    ),
                  ],
                );
              } else if (state is FetchAppointmentsLoading) {
                return const Expanded(child: MedicationsShimmer());
              } else if (state is FetchAppointmentsFailure) {
                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: LoadingError(
                      txt: state.errorMessage, height: 300, width: 200),
                );
              }
              return Container();
            },
          ),
        ),
      ),
    );
  }
}
