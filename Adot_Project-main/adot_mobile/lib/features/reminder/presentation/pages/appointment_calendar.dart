import 'dart:collection';

import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/utils/reminder_utils.dart';
import 'package:adot_mobile/features/reminder/data/model/appointment_model.dart';
import 'package:adot_mobile/features/reminder/data/model/medication_model.dart';
import 'package:adot_mobile/features/reminder/domain/entity/appointment_entity.dart';
import 'package:adot_mobile/features/reminder/domain/entity/medication_entity.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/pages/appointment_modal.dart';
import 'package:adot_mobile/features/reminder/presentation/pages/medication_modal.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/reminders_list_tile.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:table_calendar/table_calendar.dart';

class AppointmentCalendar extends StatefulWidget {
  const AppointmentCalendar({super.key});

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
  LinkedHashMap<DateTime, List<MedicationEntity>> kMedications = LinkedHashMap(
    equals: isSameDay,
    hashCode: getHashCode,
  );

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay!));
    context.read<FetchMedicationsBloc>().add(FetchMedicationsBlocEvent());
    context.read<FetchAppointmentsBloc>().add(FetchAppointmentsBlocEvent());
  }

  @override
  void dispose() {
    _selectedEvents.dispose();
    super.dispose();
  }

  List<dynamic> _getEventsForDay(DateTime day) {
    List<dynamic> events = [];

    if (selectedFilter == "appointment".tr() || selectedFilter == "all".tr()) {
      for (AppointmentEntity appointment in kAppointments[day] ?? []) {
        events.add(appointment);
      }
    }

    if (selectedFilter == "medication".tr() || selectedFilter == "all".tr()) {
      for (MedicationEntity medication in kMedications[day] ?? []) {
        events.add(medication);
      }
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
    context.read<FetchMedicationsBloc>().add(FetchMedicationsBlocEvent());
    context.read<FetchAppointmentsBloc>().add(FetchAppointmentsBlocEvent());
  }

  bool hasModel(List events, dynamic modelType) {
    for (var event in events) {
      if (event.runtimeType == modelType) {
        return true;
      }
    }
    return false;
  }

  List<String> filters = ["all".tr(), "medication".tr(), "appointment".tr()];
  String selectedFilter = "all".tr();

  void showAppointmentModal(AppointmentEntity element) {
    showModalBottomSheet(
        isScrollControlled: true,
        showDragHandle: true,
        enableDrag: true,
        context: context,
        builder: (context) {
          return AppointmentModal(
            appointmentEntity: element,
          );
        });
  }

  void showMedicationModal(MedicationEntity element) {
    showModalBottomSheet(
        isScrollControlled: true,
        showDragHandle: true,
        enableDrag: true,
        context: context,
        builder: (context) {
          return MedicationModal(
            medicationEntity: element,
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
          BlocListener<FetchMedicationsBloc, FetchMedicationsState>(
            listener: (context, state) {
              if (state is FetchMedicationsSuccess) {
                kMedications = LinkedHashMap(
                  equals: isSameDay,
                  hashCode: getHashCode,
                );
                setState(() {
                  for (MedicationEntity medication in state.events) {
                    // Check if the key already exists in the map
                    if (!kMedications.containsKey(medication.startDate)) {
                      // If not, initialize the list with the current medication
                      kMedications[medication.startDate] = [medication];
                    } else {
                      // If the key already exists, simply add the medication to the existing list
                      kMedications[medication.startDate]!.add(medication);
                    }
                  }
                });
                _selectedEvents.value = _getEventsForDay(_selectedDay!);
              }
            },
          ),
        ],
        child: Scaffold(
          backgroundColor: ThemeColors.backgroundColor,
          appBar: AppBar(
            title: Text('calendar'.tr()),
            scrolledUnderElevation: 0,
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  context.push(RouteNames.reminderRoute);
                },
              )
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 5),
                  decoration: BoxDecoration(
                    color: ThemeColors.backgroundColor,
                    borderRadius: BorderRadius.circular(12.0),
                    boxShadow: [
                      BoxShadow(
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
                        bool hasAppointment =
                            hasModel(events, AppointmentModel);
                        bool hasMedication = hasModel(events, MedicationModel);

                        if (hasAppointment && hasMedication) {
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [medicationIcon(), calendarIcon()],
                          );
                        } else if (hasAppointment) {
                          return calendarIcon();
                        } else if (hasMedication) {
                          return medicationIcon();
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
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.only(left: 20, right: 20, top: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                        border: Border.all(color: ThemeColors.primary),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10))),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
                        value: selectedFilter,
                        icon: const Icon(
                          Icons.keyboard_arrow_down,
                          color: ThemeColors.primary,
                        ),
                        items: filters.map((String items) {
                          return DropdownMenuItem(
                            value: items,
                            child: Text(
                              items,
                              style: GoogleFonts.inter(
                                color: ThemeColors.primary,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (String? value) => {
                          setState(() {
                            selectedFilter = value!;
                            _selectedEvents.value =
                                _getEventsForDay(_selectedDay!);
                          }),
                        },
                        focusColor: Colors.white,
                      ),
                    ),
                  ),
                ),
                if (_selectedEvents.value.isEmpty)
                  Expanded(
                    child: Center(
                      child: Text(
                        "noEvents".tr(),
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
                                ThemeColors.backgroundColor,
                            elements: value,
                            groupHeaderBuilder: (groupByValue) => Text(
                              DateFormat('hh:00 a')
                                  .format(groupByValue.time.toLocal()),
                              style: GoogleFonts.inter(
                                  color: ThemeColors.reminderTimeHeaderColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18),
                            ),
                            groupBy: (element) => element.time.hour,
                            itemBuilder: (context, dynamic element) {
                              if (selectedFilter == "all".tr()) {
                                return ReminderListTile(
                                    height: height,
                                    title:
                                        element.runtimeType == AppointmentModel
                                            ? element.title
                                            : element.name,
                                    onTap: () {
                                      if (element.runtimeType ==
                                          AppointmentModel) {
                                        showAppointmentModal(element);
                                      } else {
                                        showMedicationModal(element);
                                      }
                                    },
                                    image: element.runtimeType ==
                                            AppointmentModel
                                        ? AppImages.calendar
                                        : medicationTypesImages[element.type]!);
                              } else if (selectedFilter == "appointment".tr() &&
                                  element.runtimeType == AppointmentModel) {
                                return ReminderListTile(
                                  height: height,
                                  title: element.title,
                                  onTap: () {
                                    showAppointmentModal(element);
                                  },
                                  image: AppImages.calendar,
                                );
                              } else if (selectedFilter == "medication".tr() &&
                                  element.runtimeType == MedicationModel) {
                                return ReminderListTile(
                                  height: height,
                                  title: element.name,
                                  onTap: () {
                                    showMedicationModal(element);
                                  },
                                  image: element.runtimeType == AppointmentModel
                                      ? AppImages.calendar
                                      : medicationTypesImages[element.type]!,
                                );
                              } else {
                                return const SizedBox();
                              }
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

  Image medicationIcon() {
    return Image.asset(
      AppImages.capusle,
      height: 18,
      width: 18,
    );
  }
}
