import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/delete_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/appointment_bloc/appointment_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/pages/add_appointment_page.dart';
import 'package:adot_doctor/features/appointment/presentation/widgets/appointment_checklist.dart';
import 'package:adot_doctor/features/appointment/presentation/widgets/appointment_item_view.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AppointmentModal extends StatefulWidget {
  String patientId;
  AppointmentEntity appointmentEntity;
  AppointmentModal({
    super.key,
    required this.appointmentEntity,
    required this.patientId,
  });

  @override
  State<AppointmentModal> createState() => _AppointmentModalState();
}

class _AppointmentModalState extends State<AppointmentModal> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
        child: Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10.0,
        horizontal: 15,
      ),
      child: BlocListener<AppointmentBloc, AppointmentBlocState>(
        listener: (context, state) {
          if (state is AppointmentBlocSuccess) {
            context.read<FetchAppointmentsBloc>().add(
                FetchAppointmentsBlocEvent(
                    GetAppointmentParams(patientId: widget.patientId)));
            Navigator.of(context).pop();
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (builder) {
                            return AddAppointmentPage(
                              appointmentEntity: widget.appointmentEntity,
                              patientId: widget.patientId,
                            );
                          });
                    },
                    icon: const Icon(Icons.edit)),
                IconButton(
                    onPressed: () {
                      context.read<AppointmentBloc>().add(
                          DeleteAppointmentBlocEvent(DeleteAppointmentParam(
                              id: widget.appointmentEntity.id!)));
                    },
                    icon: const Icon(Icons.delete)),
              ],
            ),
            Row(
              children: [
                Image.asset(
                  AppImages.calendar,
                  width: 50,
                  height: 50,
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  DateFormat.yMMMd().format(widget.appointmentEntity.date),
                  style: GoogleFonts.inter(
                      fontSize: 20, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            AppointmentItemView(
              name: "Title",
              hintText: "Title",
              controller:
                  TextEditingController(text: widget.appointmentEntity.title),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: width * 0.4,
                  child: AppointmentItemView(
                    name: "Appointment time",
                    hintText: "Appointment time",
                    controller: TextEditingController(
                        text: DateFormat('hh:mm a')
                            .format(widget.appointmentEntity.time.toLocal())),
                  ),
                ),
                SizedBox(
                  width: width * 0.4,
                  child: AppointmentItemView(
                    name: "Reminder",
                    hintText: "Reminder",
                    controller: TextEditingController(
                      text: widget.appointmentEntity.reminder,
                    ),
                  ),
                )
              ],
            ),
            AppointmentItemView(
              name: "Frequency",
              hintText: "Frequency",
              controller: TextEditingController(
                text: widget.appointmentEntity.frequency,
              ),
            ),
            AppointmentItemView(
              name: "Description",
              hintText: "Description",
              controller: TextEditingController(
                text: widget.appointmentEntity.description,
              ),
            ),
            Row(
              children: [
                Text(
                  'Checklist',
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.w500, fontSize: 16),
                ),
                Expanded(
                  child: Container(
                    height: 1,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 200),
                child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: widget.appointmentEntity.checklist.length,
                    itemBuilder: (context, index) {
                      return AppointmentChecklist(
                        widget: Checkbox(
                            value: widget
                                .appointmentEntity.checklist[index].completed,
                            onChanged: (val) {
                              setState(() {
                                widget.appointmentEntity.checklist[index]
                                    .completed = val!;
                              });
                              context.read<AppointmentBloc>().add(
                                  EditAppointmentBlocEvent(AppointmentParams(
                                      id: widget.appointmentEntity.id,
                                      title: widget.appointmentEntity.title,
                                      description:
                                          widget.appointmentEntity.description,
                                      date: widget.appointmentEntity.date,
                                      time: widget.appointmentEntity.time,
                                      frequency:
                                          widget.appointmentEntity.frequency,
                                      reminder:
                                          widget.appointmentEntity.reminder,
                                      checklist:
                                          widget.appointmentEntity.checklist,
                                      endDate: widget.appointmentEntity.endDate,
                                      patientId: widget.patientId)));
                            }),
                        enabled: false,
                        checklistItem:
                            widget.appointmentEntity.checklist[index],
                      );
                    })),
          ],
        ),
      ),
    ));
  }

  List<String> getDaysOfWeek(DateTime start, DateTime end) {
    List<String> daysOfWeek = [];
    for (DateTime date = start;
        date.isBefore(end);
        date = date.add(const Duration(days: 1))) {
      // Get the name of the day (e.g., "Monday", "Tuesday", etc.)
      String dayName = getDayName(date.weekday);
      daysOfWeek.add(dayName);
    }
    return daysOfWeek;
  }

  String getDayName(int day) {
    switch (day) {
      case DateTime.monday:
        return 'Mon';
      case DateTime.tuesday:
        return 'Tue';
      case DateTime.wednesday:
        return 'Wed';
      case DateTime.thursday:
        return 'Thu';
      case DateTime.friday:
        return 'Fri';
      case DateTime.saturday:
        return 'Sat';
      case DateTime.sunday:
        return 'Sun';
      default:
        return '';
    }
  }
}
