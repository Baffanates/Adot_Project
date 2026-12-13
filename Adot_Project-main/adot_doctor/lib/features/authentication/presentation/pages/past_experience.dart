import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/log_in/log_in_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/current_affiliation.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/authentication_text_field.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class PastExperience extends StatefulWidget {
  PastExperienceExtra extra;
  PastExperience({super.key, required this.extra});

  @override
  State<PastExperience> createState() => _PastExperienceState();
}

class _PastExperienceState extends State<PastExperience> {
  final yearsOfExp = TextEditingController();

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
                'your past experience',
                style: GoogleFonts.inter(
                    fontSize: 22, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 10),
              Text(
                "How many years of professional experience do you have as a doctor?",
                style: GoogleFonts.inter(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                    color: ThemeColors.grey),
              ),
              const SizedBox(height: 35),
              AuthenticationTextField(
                  hintText: "Years of Experience",
                  textEditingController: yearsOfExp,
                  validation: () => {}),
              const SizedBox(
                height: 20,
              ),
              const Spacer(),
              SubmitButton(
                  onpressed: () {
                    if (yearsOfExp.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text("Please enter years of experience"),
                      ));
                      return;
                    }
                    context.push(RouteNames.currentAffiliationRoute,
                        extra: CurrentAffiliationExtra(
                            fieldOfSpeciality: widget.extra.fieldOfSpeciality,
                            yearsOfExp: yearsOfExp.text));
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

class PastExperienceExtra {
  final String fieldOfSpeciality;

  PastExperienceExtra({required this.fieldOfSpeciality});
}
