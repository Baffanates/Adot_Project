import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';
import 'package:adot_doctor/features/appointment/domain/entity/checklist_item_entity.dart';
import 'package:adot_doctor/features/appointment/domain/entity/frequency.dart';
import 'package:adot_doctor/features/appointment/domain/entity/reminder.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/appointment_bloc/appointment_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/widgets/appointment_checklist.dart';
import 'package:adot_doctor/features/appointment/presentation/widgets/appointment_textField.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/authentication_text_field.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:adot_doctor/features/medication/presentation/widgets/additional_info_dropdown.dart';
import 'package:adot_doctor/features/medication/presentation/widgets/appointment_time_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AddAppointmentPage extends StatefulWidget {
  String patientId;
  AppointmentEntity? appointmentEntity;
  AddAppointmentPage(
      {super.key, this.appointmentEntity, required this.patientId});

  @override
  State<AddAppointmentPage> createState() => _AddAppointmentPageState();
}

class _AddAppointmentPageState extends State<AddAppointmentPage> {
  List<ChecklistItemEntity> checklistItems = [];
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  String frequency = AppointmentFrequency.frequencies[0];
  String reminder = AppointmentReminder.reminders[0];

  DateTime appointmentDate = DateTime.now();
  DateTime endDate = DateTime.now();
  DateTime appointmentTime = DateTime.now();

  late Map<String, DateTime> dates;

  Map<String, DateTime> generateDateMap() {
    Map<String, DateTime> dateMap = {};

    // Get the current date
    DateTime currentDate = DateTime.now();

    // Generate date options for the next 9 months
    for (int i = 0; i < 9; i++) {
      DateTime date = currentDate.add(Duration(days: i * 30));
      String key = "${monthAbbrevations[date.month - 1]}, ${date.year}";
      dateMap[key] = date;
    }

    return dateMap;
  }

  @override
  void initState() {
    super.initState();
    dates = generateDateMap();
    if (widget.appointmentEntity != null) {
      titleController.text = widget.appointmentEntity!.title;
      descriptionController.text = widget.appointmentEntity!.description;
      appointmentDate = widget.appointmentEntity!.date;
      endDate = widget.appointmentEntity!.endDate;
      appointmentTime = widget.appointmentEntity!.time.toLocal();
      frequency = widget.appointmentEntity!.frequency.toString();
      reminder = widget.appointmentEntity!.reminder;
      checklistItems = widget.appointmentEntity!.checklist
          .map<ChecklistItemEntity>((e) => e)
          .toList();
    }
  }

  void onSubmit() {
    if (titleController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Title cannot be empty")));
      return;
    }

    if (widget.appointmentEntity != null) {
      context.read<AppointmentBloc>().add(EditAppointmentBlocEvent(
          AppointmentParams(
              id: widget.appointmentEntity!.id,
              title: titleController.text,
              description: descriptionController.text,
              date: appointmentDate,
              time: appointmentTime,
              frequency: frequency,
              reminder: reminder,
              checklist: checklistItems,
              endDate: endDate,
              patientId: widget.patientId)));
    } else {
      context.read<AppointmentBloc>().add(AddAppointmentBlocEvent(
          AppointmentParams(
              title: titleController.text,
              description: descriptionController.text,
              date: appointmentDate,
              time: DateTime(
                  appointmentDate.year,
                  appointmentDate.month,
                  appointmentDate.day,
                  appointmentTime.hour,
                  appointmentTime.minute),
              frequency: frequency,
              reminder: reminder,
              checklist: checklistItems,
              endDate: endDate,
              patientId: widget.patientId)));
    }
  }

  Future<void> _selectStartDate(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now().subtract(const Duration(days: 365 * 10)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 10)),
      locale: Locale('en', 'US'),
    );
    if (picked != null && picked != appointmentDate) {
      setState(() {
        appointmentDate = picked.start;
        endDate = picked.end;
      });
    }
  }

  Future<void> _selectAppointmentTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(appointmentTime),
      initialEntryMode: TimePickerEntryMode.inputOnly,
      builder: (BuildContext context, Widget? child) {
        return Localizations.override(
          context: context,
          locale: const Locale('en', 'US'),
          delegates: <LocalizationsDelegate>[],
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        appointmentTime = DateTime(appointmentTime.year, appointmentTime.month,
            appointmentTime.day, picked.hour, picked.minute);
      });
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return BlocListener<AppointmentBloc, AppointmentBlocState>(
      listener: (context, state) {
        if (state is AppointmentBlocSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Success"),
              backgroundColor: ThemeColors.primary,
            ),
          );
          context.read<FetchAppointmentsBloc>().add(FetchAppointmentsBlocEvent(
              GetAppointmentParams(patientId: widget.patientId)));
          Navigator.of(context).pop();
        } else if (state is AppointmentBlocError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.failure.errorMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: SingleChildScrollView(
          child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.appointmentEntity == null
                  ? 'Add appointment'
                  : "Edit appointment",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w500,
                fontSize: 20,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const SizedBox(
              height: 10,
            ),
            AuthenticationTextField(
              hintText: "Appointment title",
              textEditingController: titleController,
              validation: () {
                if (titleController.text.isEmpty) {
                  return "Title is required";
                }
                return null;
              },
            ),
            const SizedBox(
              height: 10,
            ),
            AppointmentTimePicker(
              header: Text(
                'Start date - End date',
                style: CustomTextStyle.bodyGray,
              ),
              date:
                  "${DateFormat.yMMMd().format(appointmentDate)} - ${DateFormat.yMMMd().format(endDate)}",
              onChange: () => _selectStartDate(context),
            ),
            const SizedBox(
              height: 20,
            ),
            AppointmentTimePicker(
              header: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  'Appointment time',
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.w500, fontSize: 16),
                ),
              ),
              date: DateFormat("hh:mm a").format(appointmentTime),
              onChange: () => _selectAppointmentTime(context),
            ),
            const SizedBox(
              height: 20,
            ),
            AdditionalInfoDropdown(
              title: 'Remind Me',
              dropdownValue: reminder,
              items: AppointmentReminder.reminders,
              onChanged: (String? value) {
                setState(() {
                  if (value != null) {
                    reminder = value;
                  }
                });
              },
            ),
            const SizedBox(
              height: 20,
            ),
            AdditionalInfoDropdown(
              title: 'Frequency',
              dropdownValue: frequency,
              items: AppointmentFrequency.frequencies,
              onChanged: (String? value) {
                setState(() {
                  if (value != null) {
                    frequency = value;
                  }
                });
              },
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              'Description',
              style:
                  GoogleFonts.inter(fontWeight: FontWeight.w500, fontSize: 16),
            ),
            const SizedBox(
              height: 5,
            ),
            SizedBox(
              // height: 70,
              child: AppointmentCustomTextField(
                maxLine: 4,
                hintText: 'Write description',
                editingController: descriptionController,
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
                IconButton(
                  onPressed: () {
                    setState(() {
                      checklistItems.add(
                        ChecklistItemEntity(description: "", completed: false),
                      );
                    });
                  },
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
            ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 200),
                child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: checklistItems.length,
                    itemBuilder: (context, index) {
                      return AppointmentChecklist(
                        widget: IconButton(
                            onPressed: () {
                              setState(() {
                                checklistItems.removeAt(index);
                              });
                            },
                            icon: const Icon(Icons.close)),
                        checklistItem: checklistItems[index],
                      );
                    })),
            const SizedBox(
              height: 20,
            ),
            BlocBuilder<AppointmentBloc, AppointmentBlocState>(
              builder: (context, state) {
                if (state is AppointmentBlocLoading) {
                  return SubmitButton(
                      onpressed: () {},
                      child:
                          const CircularProgressIndicator(color: Colors.white));
                }
                return SubmitButton(
                    onpressed: onSubmit,
                    child: Text(
                      "Save",
                      style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.white,
                          fontWeight: FontWeight.w400),
                    ));
              },
            )
          ],
        ),
      )),
    );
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

List<String> get monthAbbrevations => [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
