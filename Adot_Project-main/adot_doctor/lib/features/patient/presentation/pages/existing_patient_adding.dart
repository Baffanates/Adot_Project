import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/core/widgets/custom_snackbar.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/add_patient_doctor/add_patient_doctor_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients/get_patients_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/search_patient/search_patient_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/pages/patient_listing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ExistingPatientAddingPage extends StatefulWidget {
  String phoneNumber;
  ExistingPatientAddingPage({required this.phoneNumber, super.key});

  @override
  State<ExistingPatientAddingPage> createState() =>
      _ExistingPatientAddingPageState();
}

class _ExistingPatientAddingPageState extends State<ExistingPatientAddingPage> {
  @override
  Widget build(BuildContext context) {
    TextEditingController phoneController =
        TextEditingController(text: widget.phoneNumber);
    return BlocListener<AddPatientDoctorBloc, AddPatientDoctorState>(
      listener: (context, state) {
        if (state is AddPatientDoctorSuccess) {
          context
              .read<GetPatientsBloc>()
              .add(GetPatientsBlocEvent(GetPatientsParam(query: '', limit: 10, pageNumber: 1)));
          context.go(RouteNames.homeRoute);
        }
        if (state is AddPatientDoctorFailure) {
          customSnackBar(state.error);
        }
      },
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            elevation: 0,
            backgroundColor: Colors.white,
            title: Text('Connect with existing patient'),
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          body: BlocBuilder<AddPatientDoctorBloc, AddPatientDoctorState>(
            builder: (context, state) {
              if (state is AddPatientDoctorLoading) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    TextField(
                      controller: phoneController,
                      decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: () {
                              if (phoneController.text.length != 10) {
                                customSnackBar(
                                    'Please enter a valid phone number');
                                return;
                              }
                              widget.phoneNumber = phoneController.text;
                              context.read<SearchPatientBloc>().add(
                                  GetSearchedPatientEvent(
                                      phoneNumber: phoneController.text));
                            },
                            icon: Icon(Icons.search),
                          ),
                          hintText: '0900000000',
                          hintStyle: CustomTextStyle.bodyGray,
                          border: borderStyle(),
                          errorBorder: borderStyle(),
                          enabledBorder: borderStyle(),
                          focusedBorder: borderStyle()),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Searching results for ${widget.phoneNumber}',
                      style: CustomTextStyle.titleBlack2,
                    ),
                    SizedBox(height: 20),
                    BlocBuilder<SearchPatientBloc, SearchPatientState>(
                      builder: (context, state) {
                        if (state is SearchPatientLoading) {
                          return Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (state is SearchPatientSuccess) {
                          PatientEntity patient = state.patientEntity;
                          return ListTile(
                              onTap: () {
                                context.read<AddPatientDoctorBloc>().add(
                                    AddPatientDoctorEventInit(
                                        patientId: patient.id!));
                              },
                              tileColor: ThemeColors.lightGrey,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              leading: CircleAvatar(
                                backgroundImage:
                                    AssetImage(AppImages.womanAvater),
                              ),
                              title: Text(
                                '${patient.firstName} ${patient.lastName}',
                                style: CustomTextStyle.titleBlack2,
                              ),
                              subtitle: Text(
                                calcTrimester(patient.trimester!),
                                style: CustomTextStyle.bodyGraySmall,
                              ),
                              trailing: Text(
                                  patient.weekofPregnancy != null
                                      ? '${patient.weekofPregnancy} Weeks'
                                      : '',
                                  style: CustomTextStyle.bodyGraySmall));
                        }
                        if (state is SearchPatientError) {
                          return Column(
                            children: [
                              SizedBox(height: 100),
                              Text(
                                'It seems this patient is not registered, Please add this patient.',
                                textAlign: TextAlign.center,
                                style: CustomTextStyle.titleBlack3,
                              ),
                              SizedBox(height: 20),
                              SubmitButton(
                                  onpressed: () {
                                    context.push(RouteNames.addNewPatient);
                                  },
                                  child: Text(
                                    'Add New Patient',
                                    style: CustomTextStyle.nextStyle,
                                  ))
                            ],
                          );
                        }
                        return Container();
                      },
                    )
                  ],
                ),
              );
            },
          )),
    );
  }

  String calcTrimester(int number) {
    if (number == 1) {
      return 'First Trimester';
    } else if (number == 2) {
      return 'Second Trimester';
    } else if (number == 3) {
      return 'Third Trimester';
    } else {
      return 'PostPartum';
    }
  }

  OutlineInputBorder borderStyle() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: ThemeColors.primary,
      ),
    );
  }
}
