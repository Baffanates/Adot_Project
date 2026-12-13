import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/authentication_text_field.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:adot_doctor/features/medication/domain/entity/frequency.dart';
import 'package:adot_doctor/features/medication/domain/entity/meal_time.dart';
import 'package:adot_doctor/features/medication/domain/entity/medication_entity.dart';
import 'package:adot_doctor/features/medication/domain/entity/medication_types.dart';
import 'package:adot_doctor/features/medication/domain/entity/reminder.dart';
import 'package:adot_doctor/features/medication/domain/usecase/add_medication_usecase.dart';
import 'package:adot_doctor/features/medication/domain/usecase/get_medication_usecase.dart';
import 'package:adot_doctor/features/medication/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_doctor/features/medication/presentation/bloc/medication_bloc/medication_bloc.dart';
import 'package:adot_doctor/features/medication/presentation/widgets/additional_info_dropdown.dart';
import 'package:adot_doctor/features/medication/presentation/widgets/appointment_time_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AddMedicationPage extends StatefulWidget {
  final String patientId;
  MedicationEntity? medicationEntity;
  AddMedicationPage({
    super.key,
    this.medicationEntity,
    required this.patientId,
  });

  @override
  State<AddMedicationPage> createState() => _AddMedicationPageState();
}

class _AddMedicationPageState extends State<AddMedicationPage> {
  String selectedMedication = MedicationTypes.medicationTypes[0];
  String? meal;
  String frequency = MedicationFrequency.frequencies[0];
  String reminder = MedicationReminder.reminders[0];
  String selectedTimeString = timeStringsHourly[0];

  TextEditingController nameController = TextEditingController();
  TextEditingController doseController = TextEditingController();

  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now();
  DateTime medicationTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    if (widget.medicationEntity != null) {
      nameController.text = widget.medicationEntity!.name;
      doseController.text = widget.medicationEntity!.dosage;
      selectedMedication = widget.medicationEntity!.type;
      medicationTime = widget.medicationEntity!.time.toLocal();
      meal = widget.medicationEntity!.mealTime;
      frequency = widget.medicationEntity!.frequency;
      reminder = widget.medicationEntity!.reminder;
      selectedTimeString =
          timeStringsHourly[widget.medicationEntity!.time.hour];
    }
  }

  Future<void> _selectStartDate(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now().subtract(const Duration(days: 365 * 10)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 10)),
      locale: Locale('en', 'US'),
    );
    if (picked != null && picked != startDate) {
      setState(() {
        startDate = picked.start;
        endDate = picked.end;
      });
    }
  }

  void _onSubmit() {
    if (meal == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Empty meal type")));
      return;
    }

    if (nameController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Name is required")));
      return;
    }

    if (doseController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Dose is required")));
      return;
    }

    if (widget.medicationEntity != null) {
      DateTime combinedDateTime = DateTime(
        widget.medicationEntity!.startDate.year,
        widget.medicationEntity!.startDate.month,
        widget.medicationEntity!.startDate.day,
        medicationTime.hour,
        medicationTime.minute,
      );
      context.read<MedicationBloc>().add(EditMedicationBlocEvent(
          MedicationParams(
              patientId: widget.patientId,
              dosage: doseController.text,
              name: nameController.text,
              frequency: frequency,
              mealTime: meal!,
              reminder: reminder,
              time: combinedDateTime,
              type: selectedMedication,
              id: widget.medicationEntity!.id,
              startDate: startDate,
              endDate: endDate)));
      return;
    } else {
      DateTime combinedDateTime = DateTime(
        startDate.year,
        startDate.month,
        startDate.day,
        medicationTime.hour,
        medicationTime.minute,
      );
      context.read<MedicationBloc>().add(AddMedicationBlocEvent(
          MedicationParams(
              patientId: widget.patientId,
              dosage: doseController.text,
              name: nameController.text,
              frequency: frequency,
              mealTime: meal!,
              reminder: reminder,
              time: combinedDateTime,
              type: selectedMedication,
              startDate: startDate,
              endDate: endDate)));
    }
  }

  Future<void> _selectMedicationTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(medicationTime),
      initialEntryMode: TimePickerEntryMode.inputOnly,
      builder: (BuildContext context, Widget? child) {
        return Localizations.override(
          context: context,
          locale: const Locale('en', 'US'),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        medicationTime = DateTime(medicationTime.year, medicationTime.month,
            medicationTime.day, picked.hour, picked.minute);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    print(widget.medicationEntity);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return BlocListener<MedicationBloc, MedicationBlocState>(
      listener: (context, state) {
        if (state is MedicationBlocSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Success"),
              backgroundColor: ThemeColors.primary,
            ),
          );
          context.read<FetchMedicationsBloc>().add(FetchMedicationsBlocEvent(
              MedicationGetParams("", "654e83d7aa9d7d27a8f43a0b")));
          Navigator.pop(context);
        } else if (state is MedicationBlocError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.failure.errorMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.medicationEntity == null
                    ? "Add medication"
                    : "Edit medication",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              AuthenticationTextField(
                hintText: "Medication name",
                textEditingController: nameController,
                validation: () {
                  if (nameController.text.isEmpty) {
                    return "Name is required";
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 10,
              ),
              AuthenticationTextField(
                hintText: "Dosage",
                textEditingController: doseController,
                validation: () {
                  if (doseController.text.isEmpty) {
                    return "Dose is required";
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
                    "${DateFormat.yMMMd().format(startDate)} - ${DateFormat.yMMMd().format(endDate)}",
                onChange: () => _selectStartDate(context),
              ),
              const SizedBox(
                height: 10,
              ),
              AppointmentTimePicker(
                header: Text(
                  'Medication time',
                  style: CustomTextStyle.bodyGray,
                ),
                date: DateFormat('hh:mm a').format(medicationTime),
                onChange: () => _selectMedicationTime(context),
              ),
              const SizedBox(
                height: 10,
              ),
              AdditionalInfoDropdown(
                title: 'Type',
                dropdownValue: selectedMedication,
                items: MedicationTypes.medicationTypes,
                onChanged: (String? value) {
                  setState(() {
                    if (value != null) {
                      selectedMedication = value;
                    }
                  });
                },
              ),
              AdditionalInfoDropdown(
                title: 'Frequency',
                dropdownValue: frequency,
                items: MedicationFrequency.frequencies,
                onChanged: (String? value) {
                  setState(() {
                    if (value != null) {
                      frequency = value;
                    }
                  });
                },
              ),
              const SizedBox(
                height: 10,
              ),
              AdditionalInfoDropdown(
                title: 'Remind Me',
                dropdownValue: reminder,
                items: MedicationReminder.reminders,
                onChanged: (String? value) {
                  setState(() {
                    if (value != null) {
                      reminder = value;
                    }
                  });
                },
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Radio(
                        activeColor: ThemeColors.primary,
                        value: MealTime.beforeMeal,
                        fillColor: MaterialStateColor.resolveWith(
                            (states) => ThemeColors.primary),
                        groupValue: meal,
                        onChanged: (value) => {
                          setState(() {
                            meal = value;
                          })
                        },
                      ),
                      Text(MealTime.beforeMeal)
                    ],
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Radio(
                        value: MealTime.afterMeal,
                        fillColor: MaterialStateColor.resolveWith(
                            (states) => ThemeColors.primary),
                        activeColor: ThemeColors.primary,
                        groupValue: meal,
                        onChanged: (value) {
                          setState(() {
                            meal = value;
                          });
                        },
                      ),
                      Text(MealTime.afterMeal),
                    ],
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              BlocBuilder<MedicationBloc, MedicationBlocState>(
                builder: (context, state) {
                  if (state is MedicationBlocLoading) {
                    return SubmitButton(
                        onpressed: () {},
                        child: const CircularProgressIndicator(
                            color: Colors.white));
                  }
                  return SubmitButton(
                      onpressed: _onSubmit,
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
        ),
      ),
    );
  }
}
