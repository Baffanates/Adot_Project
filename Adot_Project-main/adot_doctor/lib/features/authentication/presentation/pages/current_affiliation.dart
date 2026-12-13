import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/add_hospital_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/doctor_onboarding_usecase.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/search_hospital_usecase.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/add_hospital_bloc/add_hospital_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/doctor_onboarding_bloc/doctor_onboarding_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/log_in/log_in_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/search_hospital_bloc/search_hospital_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/authentication_text_field.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/finish_sign_up_dialog.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class CurrentAffiliation extends StatefulWidget {
  CurrentAffiliationExtra extra;
  CurrentAffiliation({super.key, required this.extra});

  @override
  State<CurrentAffiliation> createState() => _CurrentAffiliationState();
}

class _CurrentAffiliationState extends State<CurrentAffiliation> {
  final currentAffiliation = TextEditingController();
  String? hospitalId;

  @override
  void initState() {
    super.initState();
    currentAffiliation.addListener(() {
      context.read<SearchHospitalBloc>().add(SearchHospitalInitialEvent(
          params: SearchHospitalParams(query: currentAffiliation.text)));

      if (currentAffiliation.text.isEmpty) {
        hospitalId = null;
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    currentAffiliation.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AddHospitalBloc, AddHospitalState>(
          listener: (context, state) {
            if (state is AddHospitalSuccess) {
              setState(() {
                hospitalId = state.hospital.id;
              });
              context.read<SearchHospitalBloc>().add(SearchHospitalInitialEvent(
                  params:
                      SearchHospitalParams(query: currentAffiliation.text)));
            }
          },
        ),
        BlocListener<DoctorOnboardingBloc, DoctorOnboardingState>(
          listener: (context, state) {
            if (state is DoctorOnboardingSuccess) {
              showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (builder) {
                    return FinishSignUpDialog();
                  });
            }
          },
        ),
      ],
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(
              top: 50.0, left: 20.0, right: 20.0, bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tell us about your current affiliation',
                style: GoogleFonts.inter(
                    fontSize: 22, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 10),
              Text(
                "Which hospital or institution are you currently employed at?",
                style: GoogleFonts.inter(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                    color: ThemeColors.grey),
              ),
              const SizedBox(height: 35),
              AuthenticationTextField(
                  hintText: "Current Hospital",
                  textEditingController: currentAffiliation,
                  validation: () => {}),
              const SizedBox(
                height: 5,
              ),
              BlocBuilder<SearchHospitalBloc, SearchHospitalState>(
                builder: (context, state) {
                  if (state is SearchHospitalSuccess &&
                      state.hospitals.isEmpty &&
                      currentAffiliation.text.isNotEmpty &&
                      hospitalId == null) {
                    return BlocBuilder<AddHospitalBloc, AddHospitalState>(
                      builder: (context, state) {
                        if (state is AddHospitalLoading) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.0),
                            child: SizedBox(
                                height: 15,
                                width: 15,
                                child: CircularProgressIndicator(
                                  color: ThemeColors.primary,
                                )),
                          );
                        }
                        return TextButton(
                          onPressed: () {
                            if(currentAffiliation.text.isEmpty) return;
                            context
                                .read<AddHospitalBloc>()
                                .add(AddHospitalInitialEvent(
                                    params: AddHospitalParams(
                                  hospitalName: currentAffiliation.text,
                                )));
                          },
                          child: Text(
                            "Create hospital",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: const Color(0xFF6B7280),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is SearchHospitalSuccess &&
                      currentAffiliation.text.isNotEmpty) {
                    return Expanded(
                      child: ListView.builder(
                          itemCount: state.hospitals.length,
                          itemBuilder: (context, index) {
                            return Container(
                              margin: const EdgeInsets.only(bottom: 3),
                              child: ListTile(
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(
                                      color: state.hospitals[index].id ==
                                              hospitalId
                                          ? ThemeColors.primary
                                          : Colors.transparent,
                                      width: 1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                onTap: () {
                                  setState(() {
                                    hospitalId = state.hospitals[index].id;
                                  });
                                },
                                selected: true,
                                leading: Image.asset(AppImages.hospital),
                                title: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      state.hospitals[index].name,
                                      style: GoogleFonts.inter(
                                        fontSize: 15,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    if (state.hospitals[index].city != null &&
                                        state.hospitals[index].country != null)
                                      Text(
                                        "${state.hospitals[index].city}, ${state.hospitals[index].country}",
                                        style: GoogleFonts.inter(
                                          fontSize: 14,
                                          color: const Color(0xFF6B7280),
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          }),
                    );
                  }

                  return Container();
                },
              ),
              const Spacer(),
              BlocBuilder<DoctorOnboardingBloc, DoctorOnboardingState>(
                builder: (context, state) {
                  if (state is DoctorOnboardingLoading) {
                    return SubmitButton(
                        onpressed: () {},
                        child: const CircularProgressIndicator(
                            color: Colors.white));
                  }
                  return SubmitButton(
                      onpressed: () {
                        if (hospitalId != null) {
                          LoginSuccess loginState =
                              context.read<LoginBloc>().state as LoginSuccess;
                          context
                              .read<DoctorOnboardingBloc>()
                              .add(DoctorOnboardingInitialEvent(
                                  params: DoctorOnboardingParams(
                                yearsOfExp: widget.extra.yearsOfExp,
                                currentAffiliation: hospitalId!,
                                token: loginState.loginEntity.token,
                                fieldOfSpeciality: widget.extra.fieldOfSpeciality,
                              )));
                        }
                      },
                      child: Text(
                        "Finish",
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

class CurrentAffiliationExtra {
  final String yearsOfExp;
  final String fieldOfSpeciality;

  CurrentAffiliationExtra({required this.yearsOfExp, required this.fieldOfSpeciality});
}
