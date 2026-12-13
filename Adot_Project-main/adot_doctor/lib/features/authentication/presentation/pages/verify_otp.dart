import 'dart:async';

import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/verify_otp_bloc/verify_otp_bloc_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/password_reset.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class VerifyOTPPage extends StatefulWidget {
  final VerifyOtpExtra extra;
  VerifyOTPPage({required this.extra, super.key});

  @override
  State<VerifyOTPPage> createState() => _VerifyOTPState();
}

class _VerifyOTPState extends State<VerifyOTPPage> {
  bool isResendActive = false;
  String otpCode = '';
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void startTimer() {
    const oneSecond = Duration(seconds: 1);
    _timer = Timer.periodic(oneSecond, (timer) {
      setState(() {
        if (_secondsRemaining > 1) {
          _secondsRemaining--;
        } else {
          _secondsRemaining = 30;
          isResendActive = true;
          timer.cancel();
        }
      });
    });
  }

  late Timer _timer;
  int _secondsRemaining = 30;
  @override
  Widget build(BuildContext context) {
    return BlocListener<VerifyOtpBlocBloc, VerifyOtpBlocState>(
      listener: (context, state) {
        if (state is VerifyOtpBlocErrorState) {
          Fluttertoast.showToast(
              msg: state.errorMessage,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.TOP,
              timeInSecForIosWeb: 1,
              backgroundColor: ThemeColors.primary,
              textColor: Colors.white,
              fontSize: 16.0);
          isResendActive = true;
        }
        if (state is VerifyOtpBlocSuccessState) {
          context.go(RouteNames.resetPasswordRoute,
              extra: PasswordResetExtra(email: widget.extra.email));
        }
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 40,
              ),
              Text('Verify OTP', style: CustomTextStyle.titleBlack),
              const SizedBox(
                height: 10,
              ),
              Text(
                  'Please verify your identity by submitting the code that was sent to your email',
                  style: CustomTextStyle.bodyGray),
              const SizedBox(
                height: 30,
              ),
              OtpTextField(
                numberOfFields: 6,
                fieldWidth: 45,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                showFieldAsBox: true,
                borderRadius: BorderRadius.circular(15),
                borderColor: Colors.grey,
                enabledBorderColor: Colors.grey,
                focusedBorderColor: Colors.grey,
                disabledBorderColor: Colors.grey,
                borderWidth: 1,
                onCodeChanged: (String code) {
                  otpCode = code;
                },

                onSubmit: (String verificationCode) {
                  isResendActive = false;
                  context.read<VerifyOtpBlocBloc>().add(
                      VerifyOtpEventImplemented(
                          email: widget.extra.email, otp: verificationCode));
                }, // end onSubmit
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('Didn’t Receive code?',
                      style: GoogleFonts.inter(fontSize: 16)),
                  Text(' $_secondsRemaining sec'),
                  TextButton(
                      onPressed: () {
                        if (isResendActive) {
                          startTimer();
                        }
                        setState(() {
                          isResendActive = false;
                        });
                      },
                      child: Text(
                        'Resend',
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            color: isResendActive
                                ? ThemeColors.primary
                                : ThemeColors.lightPrimary),
                      )),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Expanded(
                child: SizedBox(),
              ),
              BlocBuilder<VerifyOtpBlocBloc, VerifyOtpBlocState>(
                builder: (context, state) {
                  if (state is VerifyOtpBlocLoadingState) {
                    return SubmitButton(
                        onpressed: () {},
                        child: CircularProgressIndicator(
                          color: ThemeColors.lightPrimary,
                        ));
                  }
                  return SubmitButton(
                      onpressed: () {
                        context.read<VerifyOtpBlocBloc>().add(
                            VerifyOtpEventImplemented(
                                email: widget.extra.email, otp: otpCode));
                      },
                      child: Text('Next', style: CustomTextStyle.nextStyle));
                },
              ),
              SizedBox(
                height: 20,
              )
            ],
          ),
        ),
      ),
    );
  }
}

class VerifyOtpExtra {
  String email;
  VerifyOtpExtra({required this.email});
}
