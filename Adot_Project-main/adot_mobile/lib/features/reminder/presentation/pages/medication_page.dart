import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/delegate/custom_localization_delegate.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_custom_date_picker_widget.dart';
import 'package:adot_mobile/features/reminder/domain/entity/frequency.dart';
import 'package:adot_mobile/features/reminder/domain/entity/meal_time.dart';
import 'package:adot_mobile/features/reminder/domain/entity/medication_entity.dart';
import 'package:adot_mobile/features/reminder/domain/entity/medication_types.dart';
import 'package:adot_mobile/features/reminder/domain/entity/reminder.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/medication_bloc/medication_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/appointment_time_picker.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/meal_button.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/medication_input_field.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/medication_type.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/reminder_button_widget.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/reminder_drop_down.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/reminder_loading_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class MedicationPage extends StatefulWidget {
  MedicationEntity? medicationEntity;
  MedicationPage({
    super.key,
    this.medicationEntity,
  });

  @override
  State<MedicationPage> createState() => _MedicationPageState();
}

class _MedicationPageState extends State<MedicationPage> {
  String? selectedMedication;
  String? meal;
  String frequency = MedicationFrequency.frequencies[0];
  String reminder = MedicationReminder.reminders[0];
  String selectedTimeString = timeStringsHourly[0];

  TextEditingController nameController = TextEditingController();
  TextEditingController doseController = TextEditingController();

  DateTime startDate = DateTime.now();
  DateTime medicationTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    if (widget.medicationEntity != null) {
      nameController.text = widget.medicationEntity!.name;
      doseController.text = widget.medicationEntity!.dosage;
      selectedMedication = widget.medicationEntity!.type;
      medicationTime = widget.medicationEntity!.time.toLocal();
      meal = UserSimplePrefernce.getLanguage() == "English"
          ? widget.medicationEntity!.mealTime
          : MealTime.getAmharicMapping(widget.medicationEntity!.mealTime);
      frequency = widget.medicationEntity!.frequency;
      reminder = widget.medicationEntity!.reminder;
      selectedTimeString =
          timeStringsHourly[widget.medicationEntity!.time.hour];
    }
  }

  Future<void> _selectStartDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: startDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365 * 10)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 10)),
      locale: Locale('en', 'US'),
    );
    if (picked != null && picked != startDate) {
      setState(() {
        startDate = picked;
      });
    }
  }

  void _onSubmit() {
    if (meal == null || selectedMedication == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("empty_meal_type".tr())));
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
      context
          .read<MedicationBloc>()
          .add(EditMedicationBlocEvent(MedicationParams(
            dosage: doseController.text,
            name: nameController.text,
            frequency: frequency,
            mealTime: meal!,
            reminder: reminder,
            time: combinedDateTime,
            type: selectedMedication!,
            id: widget.medicationEntity!.id,
            startDate: startDate,
          )));
      return;
    } else {
      DateTime combinedDateTime = DateTime(
        startDate.year,
        startDate.month,
        startDate.day,
        medicationTime.hour,
        medicationTime.minute,
      );
      context
          .read<MedicationBloc>()
          .add(AddMedicationBlocEvent(MedicationParams(
            dosage: doseController.text,
            name: nameController.text,
            frequency: frequency,
            mealTime: meal!,
            reminder: reminder,
            time: combinedDateTime,
            type: selectedMedication!,
            startDate: startDate,
          )));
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
        medicationTime = DateTime(medicationTime.year, medicationTime.month,
            medicationTime.day, picked.hour, picked.minute);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return BlocListener<MedicationBloc, MedicationBlocState>(
      listener: (context, state) {
        if (state is MedicationBlocSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("success".tr()),
              backgroundColor: ThemeColors.primary,
            ),
          );
          context.read<FetchMedicationsBloc>().add(FetchMedicationsBlocEvent());
          context.pop();
        } else if (state is MedicationBlocError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.failure.errorMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: widget.medicationEntity != null
            ? AppBar(
                title: Text("edit_medication".tr()),
                centerTitle: true,
                scrolledUnderElevation: 0,
              )
            : null,
        body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                widget.medicationEntity == null
                    ? Text(
                        "add_medication".tr(),
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w500,
                          fontSize: 30,
                        ),
                      )
                    : Container(),
                const SizedBox(
                  height: 10,
                ),
                Center(
                  child: SizedBox(
                    height: height * 0.1,
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedMedication =
                                    MedicationTypes.suppositories;
                              });
                            },
                            child: MedicationType(
                              isSelected: selectedMedication ==
                                  MedicationTypes.suppositories,
                              image: medicationTypesImages[
                                  MedicationTypes.suppositories]!,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedMedication = MedicationTypes.pills;
                              });
                            },
                            child: MedicationType(
                              isSelected:
                                  selectedMedication == MedicationTypes.pills,
                              image:
                                  medicationTypesImages[MedicationTypes.pills]!,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedMedication = MedicationTypes.injection;
                              });
                            },
                            child: MedicationType(
                              isSelected: selectedMedication ==
                                  MedicationTypes.injection,
                              image: medicationTypesImages[
                                  MedicationTypes.injection]!,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedMedication = MedicationTypes.inhaler;
                              });
                            },
                            child: MedicationType(
                              isSelected:
                                  selectedMedication == MedicationTypes.inhaler,
                              image: medicationTypesImages[
                                  MedicationTypes.inhaler]!,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedMedication = MedicationTypes.syrup;
                              });
                            },
                            child: MedicationType(
                              isSelected:
                                  selectedMedication == MedicationTypes.syrup,
                              image:
                                  medicationTypesImages[MedicationTypes.syrup]!,
                            ),
                          ),
                        ]),
                  ),
                ),
                CustomDatePicker(
                    header: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Text("medication_date".tr(),
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500, fontSize: 16)),
                    ),
                    date: startDate,
                    onChange: () => _selectStartDate(context)),
                const SizedBox(
                  height: 10,
                ),
                MedicationInputField(
                  name: "name".tr(),
                  hintText: "omega3".tr(),
                  controller: nameController,
                ),
                MedicationInputField(
                  name: "dose".tr(),
                  hintText: "singleDose".tr(),
                  controller: doseController,
                ),
                const SizedBox(
                  height: 12,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "to_be_taken".tr(),
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w500, fontSize: 16),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MealButton(
                            text: MealTime.afterMeal,
                            isSelected: meal ==
                                (context.locale.languageCode == 'am'
                                    ? MealTime.getAmharicMapping(
                                        MealTime.afterMeal)
                                    : MealTime.afterMeal),
                            onPressed: () {
                              setState(() {
                                meal = MealTime.afterMeal;
                              });
                            }),
                        MealButton(
                            text: MealTime.beforeMeal,
                            isSelected: meal ==
                                (context.locale.languageCode == 'am'
                                    ? MealTime.getAmharicMapping(
                                        MealTime.beforeMeal)
                                    : MealTime.beforeMeal),
                            onPressed: () {
                              setState(() {
                                meal = MealTime.beforeMeal;
                              });
                            }),
                      ],
                    )
                  ],
                ),
                const SizedBox(
                  height: 12,
                ),
                ReminderDropDown(
                    header: Text("frequency".tr(),
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500, fontSize: 16)),
                    items: MedicationFrequency.frequencies,
                    dropdownValue: context.locale.languageCode == 'am'
                        ? MedicationFrequency.getAmharicMapping(frequency)
                        : frequency,
                    onChange: (String? value) {
                      setState(() {
                        frequency = value!;
                      });
                    }),
                const SizedBox(
                  height: 12,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: width * 0.4,
                      child: AppointmentTimePicker(
                        header: Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            'medication_time'.tr(),
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500, fontSize: 16),
                          ),
                        ),
                        date: medicationTime,
                        onChange: () => _selectMedicationTime(context),
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    SizedBox(
                      width: width * 0.4,
                      child: ReminderDropDown(
                          header: Text("remind_me".tr(),
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w500, fontSize: 16)),
                          items: MedicationReminder.reminders,
                          dropdownValue: context.locale.languageCode == 'am'
                              ? MedicationReminder.getAmharicMapping(reminder)
                              : reminder,
                          onChange: (String? value) {
                            setState(() {
                              reminder = value!;
                            });
                          }),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                BlocBuilder<MedicationBloc, MedicationBlocState>(
                  builder: (context, state) {
                    if (state is MedicationBlocLoading) {
                      return ReminderLoadingButton();
                    }
                    return ReminderButtonWidget(
                      buttonText: widget.medicationEntity == null
                          ? "save".tr()
                          : "edit".tr(),
                      onPressed: _onSubmit,
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
