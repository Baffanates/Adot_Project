import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/reminder/domain/entity/appointment_entity.dart';
import 'package:adot_mobile/features/reminder/domain/entity/frequency.dart';
import 'package:adot_mobile/features/reminder/domain/entity/reminder.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/delete_appointment_usecase.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/appointment_bloc/appointment_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/appointment_item_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/appointment_checklist.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class AppointmentModal extends StatefulWidget {
  AppointmentEntity appointmentEntity;
  AppointmentModal({
    super.key,
    required this.appointmentEntity,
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
            context
                .read<FetchAppointmentsBloc>()
                .add(FetchAppointmentsBlocEvent());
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
                      context.push(RouteNames.appointmentRoute,
                          extra: widget.appointmentEntity);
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
              name: "title".tr(),
              hintText: "title".tr(),
              controller:
                  TextEditingController(text: widget.appointmentEntity.title),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: width * 0.4,
                  child: AppointmentItemView(
                    name: "appointment_time".tr(),
                    hintText: "appointment_time".tr(),
                    controller: TextEditingController(
                        text: DateFormat('hh:mm a')
                            .format(widget.appointmentEntity.time.toLocal())),
                  ),
                ),
                SizedBox(
                  width: width * 0.4,
                  child: AppointmentItemView(
                    name: "reminder".tr(),
                    hintText: "reminder".tr(),
                    controller: TextEditingController(
                      text: context.locale.languageCode == "am"
                          ? AppointmentReminder.getAmharicMapping(
                              widget.appointmentEntity.reminder)
                          : widget.appointmentEntity.reminder,
                    ),
                  ),
                )
              ],
            ),
            AppointmentItemView(
              name: "frequency".tr(),
              hintText: "frequency".tr(),
              controller: TextEditingController(
                text: context.locale.languageCode == "am"
                    ? AppointmentFrequency.getAmharicMapping(
                        widget.appointmentEntity.frequency)
                    : widget.appointmentEntity.frequency,
              ),
            ),
            AppointmentItemView(
              name: "description_appointment".tr(),
              hintText: "description_appointment".tr(),
              controller: TextEditingController(
                text: widget.appointmentEntity.description,
              ),
            ),
            Row(
              children: [
                Text(
                  'checklist'.tr(),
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
                                      EditAppointmentBlocEvent(
                                          AppointmentParams(
                                    id: widget.appointmentEntity.id,
                                    title: widget.appointmentEntity.title,
                                    description:
                                        widget.appointmentEntity.description,
                                    date: widget.appointmentEntity.date,
                                    time: widget.appointmentEntity.time,
                                    frequency:
                                        widget.appointmentEntity.frequency,
                                    reminder: widget.appointmentEntity.reminder,
                                    checklist:
                                        widget.appointmentEntity.checklist,
                                  )));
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
