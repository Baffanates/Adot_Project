import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/authentication_text_field.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:adot_doctor/features/tools/domain/usecases/get_due_date_usecase.dart';
import 'package:adot_doctor/features/tools/presentation/bloc/get_due_date/get_due_date_bloc.dart';
import 'package:adot_doctor/features/tools/presentation/widgets/calculation_method_dropdown.dart';
import 'package:adot_doctor/features/medication/presentation/widgets/appointment_time_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class DueDateCalculatorPickerPage extends StatefulWidget {
  const DueDateCalculatorPickerPage({super.key});

  @override
  State<DueDateCalculatorPickerPage> createState() =>
      _DueDateCalculatorPickerPageState();
}

class _DueDateCalculatorPickerPageState
    extends State<DueDateCalculatorPickerPage> {
  String? calculationMethod;

  List<String> calculationMethods = [
    // 'Conception Date',
    'Last Period',
    'Ultra Sound'
  ];

  DateTime date = DateTime.now();
  final lastPeriodLength = TextEditingController();

  final gestationalAge = TextEditingController();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(Duration(days: 365 * 10)),
      lastDate: DateTime.now().add(Duration(days: 365 * 10)),
    );
    if (picked != null) {
      setState(() {
        date = picked;
      });
    }
  }

  Column lastPeriodInput() {
    return Column(
      children: [
        AppointmentTimePicker(
          header: Text(
            'Date',
            style: CustomTextStyle.bodyGray,
          ),
          date: DateFormat.yMMMd().format(date),
          onChange: () => _selectDate(context),
        ),
        const SizedBox(
          height: 20,
        ),
        // AuthenticationTextField(
        //     hintText: "Length",
        //     keyboardType: TextInputType.number,
        //     textEditingController: lastPeriodLength,
        //     validation: () => {}),
      ],
    );
  }

  // Widget conceptionDateInput() {
  //   return Column(
  //     children: [
  //       AppointmentTimePicker(
  //         header: Text(
  //           'Date',
  //           style: CustomTextStyle.bodyGray,
  //         ),

  //         date: DateFormat.yMMMd().format(date),
  //         onChange: () => _selectDate(context),
  //       ),
  //     ],
  //   );
  // }

  Widget ultraSoundInput() {
    return Column(
      children: [
        AppointmentTimePicker(
          header: Text(
            'Date',
            style: CustomTextStyle.bodyGray,
          ),
          date: DateFormat.yMMMd().format(date),
          onChange: () => _selectDate(context),
        ),
        const SizedBox(
          height: 20,
        ),
        AuthenticationTextField(
            keyboardType: TextInputType.number,
            hintText: "Gestational Age",
            textEditingController: gestationalAge,
            validation: () => {}),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<GetDueDateBloc, GetDueDateState>(
      listener: (context, state) {
        if (state is GetDueDateLoaded) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  'Due Date: ${DateFormat.yMMMd().format(state.dueDateCalculatorEntity.dueDate)}'),
            ),
          );
        } else if (state is GetDueDateLoadingFailed) {
          Fluttertoast.showToast(
              msg: state.errorMessage,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.TOP,
              timeInSecForIosWeb: 1,
              backgroundColor: ThemeColors.primary,
              textColor: Colors.white,
              fontSize: 16.0);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Due Date Calculator',
            style: GoogleFonts.inter(fontSize: 16),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Choose Calculation Method',
                style: GoogleFonts.inter(
                    fontSize: 22, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 10),
              Text(
                "Choose between Last Period, or Gestational Age",
                style: GoogleFonts.inter(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                    color: ThemeColors.grey),
              ),
              const SizedBox(height: 35),
              CalculationMethodDropdown(
                title: 'Calculation Method',
                dropdownValue: calculationMethod,
                items: calculationMethods,
                onChanged: (String? value) {
                  setState(() {
                    if (value != null) {
                      calculationMethod = value;
                    }
                  });
                },
              ),
              const SizedBox(
                height: 20,
              ),
              if (calculationMethod == calculationMethods[0]) lastPeriodInput(),
              // if (calculationMethod == 'Conception Date') conceptionDateInput(),
              if (calculationMethod == calculationMethods[1]) ultraSoundInput(),
              const Spacer(),
              BlocBuilder<GetDueDateBloc, GetDueDateState>(
                builder: (context, state) {
                  if (state is GetDueDateLoading) {
                    return SubmitButton(
                        onpressed: () {},
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ));
                  }

                  return SubmitButton(
                      onpressed: () {
                        if (calculationMethod == calculationMethods[0]) {
                          BlocProvider.of<GetDueDateBloc>(context)
                              .add(GetDueDateEvent(DueDateParams(
                            method: "lastPeriod",
                            date: date,
                          )));
                        }
                        //  else if (calculationMethod == 'Conception Date') {
                        //   BlocProvider.of<GetDueDateBloc>(context).add(
                        //       GetDueDateEvent(DueDateParams(
                        //           method: calculationMethod!, date: date)));
                        // }
                        else if (calculationMethod == calculationMethods[1] &&
                            gestationalAge.text.isNotEmpty) {
                          BlocProvider.of<GetDueDateBloc>(context).add(
                              GetDueDateEvent(DueDateParams(
                                  method: 'ultrasound',
                                  date: date,
                                  gestationalAge:
                                      int.parse(gestationalAge.text))));
                        }
                      },
                      child: Text(
                        "Calculate",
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
