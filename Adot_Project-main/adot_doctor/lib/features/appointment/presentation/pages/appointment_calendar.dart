import 'dart:collection';
import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/features/appointment/data/model/appointment_model.dart';
import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/pages/appointment_modal.dart';
import 'package:adot_doctor/features/appointment/presentation/pages/add_appointment_page.dart';
import 'package:adot_doctor/features/appointment/presentation/widgets/reminders_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class AppointmentCalendar extends StatefulWidget {
  String patientId;
  AppointmentCalendar({super.key, required this.patientId});

  @override
  _AppointmentCalendarState createState() => _AppointmentCalendarState();
}

class _AppointmentCalendarState extends State<AppointmentCalendar> {
  late ValueNotifier<List<dynamic>> _selectedEvents;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  LinkedHashMap<DateTime, List<AppointmentEntity>> kAppointments =
      LinkedHashMap(
    equals: isSameDay,
    hashCode: getHashCode,
  );

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay!));
    context.read<FetchAppointmentsBloc>().add(FetchAppointmentsBlocEvent(
        GetAppointmentParams(patientId: widget.patientId)));
  }

  @override
  void dispose() {
    _selectedEvents.dispose();
    super.dispose();
  }

  List<dynamic> _getEventsForDay(DateTime day) {
    List<dynamic> events = [];

    for (AppointmentEntity appointment in kAppointments[day] ?? []) {
      events.add(appointment);
    }

    return events;
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
      });

      _selectedEvents.value = _getEventsForDay(selectedDay);
    }
  }

  Future<void> _onRefresh() async {
    context.read<FetchAppointmentsBloc>().add(FetchAppointmentsBlocEvent(
        GetAppointmentParams(patientId: widget.patientId)));
  }

  bool hasModel(List events, dynamic modelType) {
    for (var event in events) {
      if (event.runtimeType == modelType) {
        return true;
      }
    }
    return false;
  }

  void showAppointmentModal(AppointmentEntity element) {
    showModalBottomSheet(
        isScrollControlled: true,
        showDragHandle: true,
        enableDrag: true,
        context: context,
        builder: (context) {
          return AppointmentModal(
            appointmentEntity: element,
            patientId: widget.patientId,
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    final kToday = DateTime.now();
    final kFirstDay = DateTime(kToday.year - 10, kToday.month, kToday.day);
    final kLastDay = DateTime(kToday.year + 10, kToday.month, kToday.day);

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: MultiBlocListener(
        listeners: [
          BlocListener<FetchAppointmentsBloc, FetchAppointmentsState>(
            listener: (context, state) {
              if (state is FetchAppointmentsSuccess) {
                kAppointments = LinkedHashMap(
                  equals: isSameDay,
                  hashCode: getHashCode,
                );
                setState(() {
                  for (AppointmentEntity appointment in state.events) {
                    // Check if the key already exists in the map
                    if (!kAppointments.containsKey(appointment.date)) {
                      // If not, initialize the list with the current appointment
                      kAppointments[appointment.date] = [appointment];
                    } else {
                      // If the key already exists, simply add the appointment to the existing list
                      kAppointments[appointment.date]!.add(appointment);
                    }
                  }
                });
                _selectedEvents.value = _getEventsForDay(_selectedDay!);
              }
            },
          ),
        ],
        child: Scaffold(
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
          backgroundColor: Colors.white,
          body: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.only(bottom: 5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: [
                    const BoxShadow(
                      color: Colors.grey,
                      spreadRadius: 0.4,
                      blurRadius: 0.3,
                      offset: Offset(0, 0.2),
                    ),
                  ],
                ),
                child: TableCalendar<dynamic>(
                  headerStyle: HeaderStyle(
                      titleCentered: true,
                      formatButtonVisible: false,
                      titleTextStyle: GoogleFonts.inter(
                          color: ThemeColors.primary, fontSize: 20)),
                  firstDay: kFirstDay,
                  lastDay: kLastDay,
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  eventLoader: _getEventsForDay,
                  startingDayOfWeek: StartingDayOfWeek.monday,
                  calendarBuilders: CalendarBuilders(
                    markerBuilder: (context, day, events) {
                      if (day == _selectedDay) {
                        return Container();
                      }
                      bool hasAppointment = hasModel(events, AppointmentModel);

                      if (hasAppointment) {
                        return calendarIcon();
                      } else {
                        return Container();
                      }
                    },
                  ),
                  calendarStyle: CalendarStyle(
                      selectedDecoration: const BoxDecoration(
                        color: ThemeColors.primary,
                        shape: BoxShape.circle,
                      ),
                      todayDecoration: BoxDecoration(
                        border: Border.all(
                          color: ThemeColors.primary,
                        ),
                        shape: BoxShape.circle,
                      ),
                      todayTextStyle: GoogleFonts.inter(color: Colors.black)),
                  onDaySelected: _onDaySelected,
                  onPageChanged: (focusedDay) {
                    _focusedDay = focusedDay;
                  },
                ),
              ),
              const SizedBox(height: 8.0),
              if (_selectedEvents.value.isEmpty)
                Expanded(
                  child: Center(
                    child: Text(
                      "No events",
                      style: GoogleFonts.inter(
                        color: ThemeColors.waterMarkColor,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              if (_selectedEvents.value.isNotEmpty)
                ValueListenableBuilder<List<dynamic>>(
                  valueListenable: _selectedEvents,
                  builder: (context, value, _) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GroupedListView<dynamic, dynamic>(
                          physics: const AlwaysScrollableScrollPhysics(),
                          stickyHeaderBackgroundColor:
                              ThemeColors.graphBackground,
                          elements: value,
                          groupHeaderBuilder: (groupByValue) => Text(
                            DateFormat('hh:00 a')
                                .format(groupByValue.time.toLocal()),
                            style: GoogleFonts.inter(
                                color: ThemeColors.coolGray700,
                                fontWeight: FontWeight.w500,
                                fontSize: 18),
                          ),
                          groupBy: (element) => element.time.hour,
                          itemBuilder: (context, dynamic element) {
                            return ReminderListTile(
                              height: height,
                              title: element.title,
                              onTap: () {
                                showAppointmentModal(element);
                              },
                              image: AppImages.calendar,
                            );
                          }, // optional
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Image calendarIcon() {
    return Image.asset(
      AppImages.calendar,
      height: 18,
      width: 18,
    );
  }
}

int getHashCode(DateTime key) {
  return key.day * 1000000 + key.month * 10000 + key.year;
}
