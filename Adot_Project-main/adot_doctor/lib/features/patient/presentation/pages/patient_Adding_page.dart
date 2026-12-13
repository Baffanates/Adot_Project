import 'dart:math';

import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/core/widgets/custom_snackbar.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:adot_doctor/features/medication/presentation/widgets/additional_info_dropdown.dart';
import 'package:adot_doctor/features/patient/domain/usecases/addNewPatientUsecase.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/add_new_patient/add_new_patient_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients/get_patients_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/custom_phone_number_widget.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/patient_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class PatientAddingPage extends StatefulWidget {
  const PatientAddingPage({super.key});

  @override
  State<PatientAddingPage> createState() => _PatientAddingPageState();
}

class _PatientAddingPageState extends State<PatientAddingPage> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController gestationAgeController = TextEditingController();
  DateTime? lmp;
  DateTime? firstUltrasoundDate;

  @override
  Widget build(BuildContext context) {
    void onAddPatientPressed() {
      if (firstNameController.text.isEmpty && lastNameController.text.isEmpty) {
        customSnackBar('Please enter first name and last name');
        return;
      }
      if (phoneController.text.isEmpty && emailController.text.isEmpty) {
        customSnackBar('Please enter phone number or email address');
        return;
      }
      if (emailController.text.isNotEmpty &&
          !emailController.text.contains(RegExp(
              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+"))) {
        customSnackBar('Please enter valid email address');
        return;
      }
      if (lmp == null && firstUltrasoundDate == null) {
        customSnackBar(
            'Please enter last month of menstruation or ultrasound date');
        return;
      }
      if (gestationAgeController.text.isNotEmpty &&
          int.tryParse(gestationAgeController.text) == null) {
        customSnackBar('Please enter valid gestation age');
        return;
      }

      if (int.tryParse(gestationAgeController.text) != null &&
          (int.tryParse(gestationAgeController.text)! <= 0 ||
              int.tryParse(gestationAgeController.text)! >= 13)) {
        customSnackBar(
            'Please enter valid gestation age. gestation age must be between 1 and 12');
        return;
      }
      if (firstUltrasoundDate != null &&
          int.tryParse(gestationAgeController.text) == null) {
        customSnackBar(
            'since you have ultrasound date please enter gestation age');
        return;
      }
      if (firstUltrasoundDate == null &&
          int.tryParse(gestationAgeController.text) != null) {
        customSnackBar(
            'since you have entered gestation age please enter ultrasound date');
        return;
      }
      context.read<AddNewPatientBloc>().add(AddNewPatientEventImplemented(
          param: AddNewPatientParam(
              email: emailController.text,
              firstName: firstNameController.text,
              lastName: lastNameController.text,
              phoneNumber: phoneController.text,
              lmp: lmp,
              firstUltrasoundDate: firstUltrasoundDate,
              gestationalAge: int.tryParse(gestationAgeController.text))));
    }

    return BlocListener<AddNewPatientBloc, AddNewPatientState>(
      listener: (context, state) {
        if (state is AddNewPatientSuccess) {
          customSnackBar('Patient added successfully');

          context
              .read<GetPatientsBloc>()
              .add(GetPatientsBlocEvent(GetPatientsParam(query: '', limit: 10, pageNumber: 1)));
          context.go(RouteNames.homeRoute);
        } else if (state is AddNewPatientFailure) {
          customSnackBar(state.error);
        }
      },
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            elevation: 0,
            backgroundColor: Colors.white,
            title: Text('Add New Patient'),
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.only(bottom: 20, top: 10),
            child: BlocBuilder<AddNewPatientBloc, AddNewPatientState>(
              builder: (context, state) {
                if (state is AddNewPatientLoading) {
                  return SubmitButton(
                      onpressed: () {},
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ));
                }

                return SubmitButton(
                  child: Text(
                    'Add Patient',
                    style: CustomTextStyle.nextStyle,
                  ),
                  onpressed: onAddPatientPressed,
                );
              },
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                PatientTextField(
                  title: 'First Name',
                  controller: firstNameController,
                  isMandatory: true,
                ),
                PatientTextField(
                  title: 'Last Name',
                  controller: lastNameController,
                  isMandatory: true,
                ),
                CustomPhoneNumberWidget(
                  controller: phoneController,
                  isMandatory: true,
                  title: 'Phone Number',
                ),
                PatientTextField(
                  title: 'Email Address',
                  controller: emailController,
                  isMandatory: false,
                ),
                GestureDetector(
                    onTap: () async {
                      DateTime currentDate = DateTime.now();
                      DateTime firstDate =
                          currentDate.subtract(const Duration(days: 30 * 9));
                      final DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: lmp ?? DateTime.now(),
                        firstDate: firstDate,
                        lastDate: currentDate,
                      );
                      if (pickedDate != null) {
                        setState(() {
                          lmp = pickedDate;
                        });
                      }
                    },
                    child: patient_date_picker(
                        context, 'Last Month of menstruation', lmp)),
                GestureDetector(
                    onTap: () async {
                      DateTime currentDate = DateTime.now();
                      DateTime firstDate =
                          currentDate.subtract(const Duration(days: 30 * 9));
                      final DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: lmp ?? DateTime.now(),
                        firstDate: firstDate,
                        lastDate: currentDate,
                      );
                      if (pickedDate != null) {
                        setState(() {
                          firstUltrasoundDate = pickedDate;
                        });
                      }
                    },
                    child: patient_date_picker(
                        context, 'First Ultrasound Date', firstUltrasoundDate)),
                PatientTextField(
                  title: 'Gestational Age',
                  controller: gestationAgeController,
                  isMandatory: false,
                ),
              ],
            ),
          )),
    );
  }

  Widget patient_date_picker(BuildContext context, String title, DateTime? dd) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 16, bottom: 8, left: 16, right: 16),
      padding: EdgeInsets.only(left: 16, top: 8, right: 16, bottom: 8),
      decoration: BoxDecoration(
          color: ThemeColors.lightGrey,
          borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: CustomTextStyle.bodyGray,
              ),
              SizedBox(
                height: 8,
              ),
              dd == null
                  ? Text(
                      'Select Date',
                      style: CustomTextStyle.titleBlack2,
                    )
                  : Text(DateFormat.yMMMd().format(dd!),
                      style: CustomTextStyle.titleBlack2)
            ],
          ),
          Icon(Icons.calendar_month_outlined)
        ],
      ),
    );
  }
}
