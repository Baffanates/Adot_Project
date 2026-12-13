import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/constants/tool_tip_info.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/utils/validations.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/additional_vitals_usecase.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/additional_vitals/additional_vitals_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_blood_type_selection.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_check_box_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_custom_date_picker_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_loading_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_date_picker_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_header_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_show_info_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_text_input.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_week_selection.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:google_fonts/google_fonts.dart';

class AdditionalVitalsPage extends StatefulWidget {
  const AdditionalVitalsPage({super.key});

  @override
  State<AdditionalVitalsPage> createState() => _AdditionalVitalsPageState();
}

class _AdditionalVitalsPageState extends State<AdditionalVitalsPage> {
  DateTime? lastMentrualCycle;
  int? bloodType;
  DateTime? dueDate;
  int? selectedWeek;
  bool? isDiabetic;
  bool? isHyperTensive;
  bool? isHypoTensive;
  DateTime? birthDate;
  DateTime? ultrasoundDate;
  TextEditingController childrenController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
  }

  void displayMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  // Function to handle form submission
  void _submitForm() {
    if (lastMentrualCycle == null &&
        (selectedWeek == null && ultrasoundDate == null)) {
      displayMessage("additionalPropertiesRequired".tr());
      return;
    } else if (lastMentrualCycle == null &&
        (selectedWeek == null || ultrasoundDate == null)) {
      displayMessage("additionalPropertiesRequired".tr());
      return;
    } else if (birthDate == null) {
      displayMessage("ageRequired".tr());
      return;
    } else if (isHyperTensive != null &&
        isHypoTensive != null &&
        isHyperTensive == true &&
        isHypoTensive == true) {
      displayMessage("hypertensiveHypotensiveError".tr());
      return;
    }
    if (formKey.currentState!.validate()) {
      context.read<AdditionalVitalsBloc>().add(AdditionalVitalsEvent(
            additionalVitalsParams: AdditionalVitalsParams(
              bloodType: bloodType != null ? bloodTypes[bloodType!] : null,
              lastMentrualCycle: lastMentrualCycle,
              dueDate: dueDate,
              selectedWeek: selectedWeek,
              isDiabetic: isDiabetic,
              isHypertensive: isHyperTensive,
              isHypotensive: isHypoTensive,
              birthDate: birthDate,
              numberOfChildren: int.tryParse(childrenController.text),
              firstUltraSoundDate: ultrasoundDate,
            ),
          ));
    }
  }

  Future<void> _selectMenstrualDate(BuildContext context) async {
    DateTime currentDate = DateTime.now();
    DateTime firstDate = currentDate.subtract(const Duration(days: 30 * 9));
    final DateTime? picked = await showDatePicker(
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      context: context,
      initialDate: lastMentrualCycle ?? DateTime.now(),
      firstDate: firstDate,
      lastDate: currentDate,
    );
    if (picked != null && picked != lastMentrualCycle) {
      setState(() {
        lastMentrualCycle = picked;
      });
    }
  }

  Future<void> _selectBirthDate(BuildContext context) async {
    DateTime currentDate = DateTime.now();
    DateTime firstDate = currentDate.subtract(const Duration(days: 365 * 51));
    final DateTime? picked = await showDatePicker(
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      context: context,
      initialDate: birthDate ?? DateTime.now(),
      firstDate: firstDate,
      lastDate: currentDate,
    );
    if (picked != null && picked != birthDate) {
      setState(() {
        birthDate = picked;
      });
    }
  }

  Future<void> _selectUltrasoundDate(BuildContext context) async {
    DateTime currentDate = DateTime.now();
    DateTime firstDate = currentDate.subtract(const Duration(days: 30 * 9));
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: ultrasoundDate ?? DateTime.now(),
      firstDate: firstDate,
      lastDate: currentDate,
    );
    if (picked != null && picked != ultrasoundDate) {
      setState(() {
        ultrasoundDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.backgroundColor,
      body: BlocConsumer<AdditionalVitalsBloc, AdditionalVitalsFormState>(
        listener: (context, state) {
          if (state is AdditionalVitalsSuccess) {
            context.go(RouteNames.homePageRoute);
          } else if (state is AdditionalVitalsFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
              ),
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 10,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Header(
                        topText: "Adot",
                        bottomText: '',
                        logoImagePath: AppImages.roadMap,
                      ),
                      Text(
                        "completeSignUp".tr(),
                        style: GoogleFonts.inter(
                          color: ThemeColors.primary,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomDatePicker(
                          header: Container(
                            margin: EdgeInsets.only(bottom: 10),
                            child: Text("birthDate".tr(),
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w400,
                                    color: ThemeColors.inputLabelColor)),
                          ),
                          date: birthDate,
                          onChange: () => _selectBirthDate(context)),
                      const SizedBox(
                        height: 20,
                      ),
                      CustomTextInput(
                          headerText: "numberOfChildren".tr(),
                          isRequired: false,
                          hintText: '0',
                          textEditingController: childrenController,
                          validation: validateNumberOfChildren,
                          keyboardType: TextInputType.number),
                      DatePickerWidget(
                        header: ShowInfoDialog(
                            headerText: "dueDateHeader".tr(),
                            infoText: ToolTipInfo.dueDateInfo),
                        dueDate: dueDate,
                        changeDueDate: (value) {
                          setState(() {
                            dueDate = value;
                          });
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      AuthenticationBloodTypeSelection(
                        header: ShowInfoDialog(
                          infoText: ToolTipInfo.bloodTypeInfo,
                          headerText: 'bloodTypeHeader'.tr(),
                        ), // Update tooltip info
                        selectedBloodType: bloodType,
                        onTap: (type) {
                          setState(() {
                            bloodType = type;
                          });
                        },
                      ),
                      // DropDownWidget(
                      //   header: ShowInfoDialog(
                      //     infoText: ToolTipInfo.bloodTypeInfo,
                      //     headerText: 'bloodTypeHeader'.tr(),
                      //   ),
                      //   dropdownValue: bloodType,
                      //   onChange: (String? newValue) {
                      //     setState(() {
                      //       bloodType = newValue!;
                      //     });
                      //   },
                      //   items: bloodTypes,
                      // ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomDatePicker(
                          header: ShowInfoDialog(
                              infoText: ToolTipInfo.lastMensInfo,
                              headerText: 'lastMensHeader'.tr()),
                          date: lastMentrualCycle,
                          onChange: () => _selectMenstrualDate(context)),
                      const SizedBox(
                        height: 20,
                      ),
                      CustomDatePicker(
                          header: ShowInfoDialog(
                              infoText: ToolTipInfo.ultraSoundInfo,
                              headerText: 'firstUltraSoundDate'.tr()),
                          date: ultrasoundDate,
                          onChange: () => _selectUltrasoundDate(context)),
                      const SizedBox(
                        height: 20,
                      ),
                      WeekSelection(
                        header: ShowInfoDialog(
                            infoText: ToolTipInfo.gestationalAgeInfo,
                            headerText:
                                'gestationalAge'.tr()), // Update tooltip info
                        selectedWeek: selectedWeek,
                        onTap: (week) {
                          setState(() {
                            selectedWeek = week;
                          });
                        },
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      CustomCheckBox(
                        choice: isDiabetic,
                        onChanged: (value) {
                          setState(() {
                            isDiabetic = value;
                          });
                        },
                        header: ShowInfoDialog(
                            headerText: "areYouDiabeticHeader".tr(),
                            infoText: ToolTipInfo.healthInfo),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomCheckBox(
                        choice: isHyperTensive,
                        onChanged: (value) {
                          setState(() {
                            isHyperTensive = value;
                          });
                        },
                        header: ShowInfoDialog(
                            headerText: "areYouHypertensiveHeader".tr(),
                            infoText: ToolTipInfo.healthInfo),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomCheckBox(
                        choice: isHypoTensive,
                        onChanged: (value) {
                          setState(() {
                            isHypoTensive = value;
                          });
                        },
                        header: ShowInfoDialog(
                            headerText: "areYouHypotensiveHeader".tr(),
                            infoText: ToolTipInfo.healthInfo),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      BlocBuilder<AdditionalVitalsBloc,
                          AdditionalVitalsFormState>(
                        builder: (context, state) {
                          if (state is AdditionalVitalsLoading) {
                            return CustomLoadingButtonWidget();
                          }
                          return CustomButtonWidget(
                            buttonText: 'finishButton'.tr(),
                            onPressed: _submitForm,
                          );
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
