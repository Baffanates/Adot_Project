import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/delegate/custom_localization_delegate.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_custom_date_picker_widget.dart';
import 'package:adot_mobile/features/reminder/domain/entity/appointment_entity.dart';
import 'package:adot_mobile/features/reminder/domain/entity/checklist_item_entity.dart';
import 'package:adot_mobile/features/reminder/domain/entity/frequency.dart';
import 'package:adot_mobile/features/reminder/domain/entity/reminder.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/appointment_bloc/appointment_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/appointment_time_picker.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/appointments_dropdown.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/appointment_button.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/appointment_checklist.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/appointment_textField.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/medication_input_field.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/reminder_loading_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class AppointmentPage extends StatefulWidget {
  AppointmentEntity? appointmentEntity;
  AppointmentPage({super.key, this.appointmentEntity});

  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  List<ChecklistItemEntity> checklistItems = [];
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  String frequency = AppointmentFrequency.frequencies[0];
  String reminder = AppointmentReminder.reminders[0];

  DateTime appointmentDate = DateTime.now();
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
          .showSnackBar(SnackBar(content: Text("empty_title_error".tr())));
      return;
    }

    if (widget.appointmentEntity != null) {
      context
          .read<AppointmentBloc>()
          .add(EditAppointmentBlocEvent(AppointmentParams(
            id: widget.appointmentEntity!.id,
            title: titleController.text,
            description: descriptionController.text,
            date: appointmentDate,
            time: appointmentTime,
            frequency: frequency,
            reminder: reminder,
            checklist: checklistItems,
          )));
    } else {
      context
          .read<AppointmentBloc>()
          .add(AddAppointmentBlocEvent(AppointmentParams(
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
          )));
    }
  }

  Future<void> _selectAppointmentDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: appointmentDate,
      firstDate: DateTime.now().subtract(Duration(days: 365 * 10)),
      lastDate: DateTime.now().add(Duration(days: 365 * 10)),
      locale: Locale('en', 'US'),
    );
    if (picked != null && picked != appointmentDate) {
      setState(() {
        appointmentDate = picked;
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
          delegates: <LocalizationsDelegate>[
            CustomLocalizationsDelegate(),
            // ...GlobalMaterialLocalizations.delegates,
          ],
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
              content: Text("success".tr()),
              backgroundColor: ThemeColors.primary,
            ),
          );
          context
              .read<FetchAppointmentsBloc>()
              .add(FetchAppointmentsBlocEvent());
          context.pop();
        } else if (state is AppointmentBlocError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.failure.errorMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: ThemeColors.backgroundColor,
        appBar: widget.appointmentEntity != null
            ? AppBar(
                title: Text("edit_appointment".tr()),
                centerTitle: true,
                scrolledUnderElevation: 0,
              )
            : null,
        body: SingleChildScrollView(
            child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              widget.appointmentEntity == null
                  ? Text(
                      'add_appointment'.tr(),
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 30,
                      ),
                    )
                  : Container(),
              const SizedBox(
                height: 10,
              ),
              CustomDatePicker(
                  header: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Text("appointment_date".tr(),
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500, fontSize: 16)),
                  ),
                  date: appointmentDate,
                  onChange: () => _selectAppointmentDate(context)),
              const SizedBox(
                height: 10,
              ),
              MedicationInputField(
                name: "title".tr(),
                hintText: "appointmentTitle".tr(),
                controller: titleController,
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: width * 0.4,
                    child: AppointmentTimePicker(
                      header: Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          'appointment_time'.tr(),
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500, fontSize: 16),
                        ),
                      ),
                      date: appointmentTime,
                      onChange: () => _selectAppointmentTime(context),
                    ),
                  ),
                  SizedBox(
                    width: width * 0.4,
                    child: AppointmentDropDown(
                        fontSize: 16,
                        header: Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            'remind_me'.tr(),
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500, fontSize: 16),
                          ),
                        ),
                        items: AppointmentReminder.reminders,
                        dropdownValue: context.locale.languageCode == 'am'
                            ? AppointmentReminder.getAmharicMapping(reminder)
                            : reminder,
                        onChange: (String? value) {
                          setState(() {
                            reminder = value!;
                          });
                        },
                        color: Colors.grey),
                  )
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              AppointmentDropDown(
                  fontSize: 16,
                  header: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      'frequency'.tr(),
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w500, fontSize: 16),
                    ),
                  ),
                  items: AppointmentFrequency.frequencies,
                  dropdownValue: context.locale.languageCode == 'am'
                      ? AppointmentFrequency.getAmharicMapping(frequency)
                      : frequency,
                  onChange: (String? value) {
                    setState(() {
                      frequency = value!;
                    });
                  },
                  color: Colors.grey),
              const SizedBox(
                height: 20,
              ),
              Text(
                'description_appointment'.tr(),
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500, fontSize: 16),
              ),
              const SizedBox(
                height: 5,
              ),
              SizedBox(
                // height: 70,
                child: AppointmentCustomTextField(
                  maxLine: 4,
                  hintText: 'write_description'.tr(),
                  editingController: descriptionController,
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
                  IconButton(
                    onPressed: () {
                      setState(() {
                        checklistItems.add(
                          ChecklistItemEntity(
                              description: "", completed: false),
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
                    return ReminderLoadingButton();
                  }
                  return AppointmentButton(
                      buttonText: widget.appointmentEntity != null
                          ? "edit".tr()
                          : 'apply'.tr(),
                      onPressed: onSubmit);
                },
              )
            ],
          ),
        )),
      ),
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
