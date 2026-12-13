import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/send_otp_bloc/send_otp_bloc_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/verify_otp.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/authentication_text_field.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class EmailEnter extends StatelessWidget {
  const EmailEnter({super.key});

  @override
  Widget build(BuildContext context) {
    final emailTextEditingController = TextEditingController();
    return BlocListener<SendOtpBlocBloc, SendOtpBlocState>(
      listener: (context, state) {
        if (state is SendOtpBlocSuccessState) {
          context.push(RouteNames.verifyOtpPasswordRoute,
              extra: VerifyOtpExtra(
                email: emailTextEditingController.text,
              ));
        }
        if (state is SendOtpBlocErrorState) {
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
        body: Padding(
          padding: const EdgeInsets.only(
              top: 50.0, left: 20.0, right: 20.0, bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter Email',
                style: GoogleFonts.inter(
                    fontSize: 22, fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: 10,
              ),
              Text("Enter the email address associated with your account",
                  style: CustomTextStyle.bodyGray),
              const SizedBox(height: 50),
              AuthenticationTextField(
                  hintText: "Email",
                  textEditingController: emailTextEditingController,
                  validation: () => {}),
              Expanded(child: SizedBox()),
              BlocBuilder<SendOtpBlocBloc, SendOtpBlocState>(
                builder: (context, state) {
                  if (state is SendOtpBlocLoadingState) {
                    return SubmitButton(
                        onpressed: () {},
                        child: CircularProgressIndicator(
                          color: ThemeColors.lightPrimary,
                        ));
                  }
                  return SubmitButton(
                      onpressed: () {
                        context.read<SendOtpBlocBloc>().add(
                            SendOtpEventImplemented(
                                email: emailTextEditingController.text));
                      },
                      child: Text(
                        'Next',
                        style: CustomTextStyle.nextStyle,
                      ));
                },
              ),
              SizedBox(height: 20)
            ],
          ),
        ),
      ),
    );
  }
}
