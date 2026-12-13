import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/log_in/log_in_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/past_experience.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/authentication_text_field.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class FieldOfSpeciality extends StatefulWidget {
  const FieldOfSpeciality({super.key});

  @override
  State<FieldOfSpeciality> createState() => _FieldOfSpecialityState();
}

class _FieldOfSpecialityState extends State<FieldOfSpeciality> {
  final fieldOfSpeciality = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginFormState>(
      listener: (context, state) {
        if (state is LoginFailed) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(state.errorMessage),
          ));
        }
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(
              top: 50.0, left: 20.0, right: 20.0, bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tell us about',
                style: GoogleFonts.inter(
                    fontSize: 22, fontWeight: FontWeight.w500),
              ),
              Text(
                'your field of speciality',
                style: GoogleFonts.inter(
                    fontSize: 22, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 10),
              Text(
                "What is your field of speciality?",
                style: GoogleFonts.inter(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                    color: ThemeColors.grey),
              ),
              const SizedBox(height: 35),
              AuthenticationTextField(
                  hintText: "Field of Speciality",
                  textEditingController: fieldOfSpeciality,
                  validation: () => {}),
              const SizedBox(
                height: 20,
              ),
              const Spacer(),
              SubmitButton(
                  onpressed: () {
                    if (fieldOfSpeciality.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text("Field of speciality is required"),
                      ));
                      return;
                    }
                    context.push(RouteNames.pastExperienceRoute,
                        extra: PastExperienceExtra(
                            fieldOfSpeciality: fieldOfSpeciality.text));
                  },
                  child: Text(
                    "Next",
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w400),
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
