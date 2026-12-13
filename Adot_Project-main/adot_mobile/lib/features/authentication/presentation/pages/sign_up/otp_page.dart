import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/verify_otp/verify_otp_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/pages/login/reset_password_page.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_loading_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_header_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_otp_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:google_fonts/google_fonts.dart';

class OtpPage extends StatefulWidget {
  OtpPage({Key? key, required this.extra}) : super(key: key);
  OtpPageExtra extra;

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  // String phoneNumber = widget.phoneNumber;
  List<TextEditingController> otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );

  void _submit() {
    String otp = "";
    if (!isOtpFilled()) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('valuesMustBeFilled'.tr())));
      return;
    }
    for (TextEditingController numvalue in otpControllers) {
      otp += numvalue.text.trim().toString();
    }
    context.read<VerifyOtpBloc>().add(VerifyOtpButtonEvent(
        phoneNumber: widget.extra.phoneNumber,
        otp: otp,
        email: widget.extra.email,
        isByEmail: widget.extra.isByEmail,
        prevPage: widget.extra.prevPage));
  }

  bool isOtpFilled() {
    return otpControllers.every((controller) => controller.text.isNotEmpty);
  }

  void _resend() {
    context.read<VerifyOtpBloc>().add(ResendOtpButtonEvent(
        phoneNumber: widget.extra.phoneNumber,
        email: widget.extra.email,
        isByEmail: widget.extra.isByEmail));
  }

  @override
  Widget build(BuildContext context) {
    // VerifyOtpBloc _verifybloc=VerifyOtpBloc();
    return BlocConsumer<VerifyOtpBloc, VerifyOtpState>(
      listener: (context, state) {
        if (state is VerifyOtpLoadedState &&
            widget.extra.prevPage == RouteNames.signupRoute) {
          context.go(RouteNames.additionalVitalsRoute);
        } else if (state is VerifyOtpLoadedState &&
            widget.extra.prevPage == RouteNames.forgotPasswordRoute) {
          context.go(RouteNames.resetPasswordRoute,
              extra: ResetPasswordExtra(
                  phoneNumber: widget.extra.phoneNumber,
                  email: widget.extra.email,
                  isByEmail: widget.extra.isByEmail));
        } else if (state is VerifyOtpErrorState) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.errorMessage)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: ThemeColors.backgroundColor,
          body: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Header(
                    topText: "Adot",
                    bottomText: "",
                    logoImagePath: AppImages.otpImage,
                    showBackButton: true,
                  ),
                  Text(
                    widget.extra.isByEmail
                        ? "checkYourEmail".tr()
                        : "checkYourSMS".tr(),
                    style: GoogleFonts.inter(
                        color: ThemeColors.primary,
                        fontSize: 40,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Text.rich(
                    TextSpan(
                      text: "weSentConfirmationCodeTo".tr(),
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: ThemeColors.inputLabelColor,
                      ),
                      children: [
                        TextSpan(
                          text: widget.extra.isByEmail
                              ? widget.extra.email
                              : widget.extra.phoneNumber,
                          style: GoogleFonts.inter(
                            fontSize: 14.0,
                            fontWeight:
                                FontWeight.w500, // Set the desired font size
                            color: ThemeColors
                                .primary, // Set the color for the phone number
                          ),
                        ),
                        TextSpan(
                          text: "makeSureEnterCorrectCode".tr(),
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: ThemeColors.inputLabelColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  OtpWidget(
                    otpControllers: otpControllers,
                  ),
                  const SizedBox(
                    height: 60,
                  ),
                  BlocBuilder<VerifyOtpBloc, VerifyOtpState>(
                    builder: (context, state) {
                      if (state is VerifyOtpLoadingState) {
                        return CustomLoadingButtonWidget();
                      }
                      return CustomButtonWidget(
                        buttonText: "verify".tr(),
                        onPressed: _submit,
                      );
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "didntReceiveCode".tr(),
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                                color: ThemeColors.termsAndConditionsColor,
                              ),
                            ),
                            TextButton(
                              onPressed: _resend,
                              child: Text(
                                "resendCode".tr(),
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 13,
                                  color: ThemeColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class OtpPageExtra {
  final String prevPage;
  final String email;
  final bool isByEmail;
  final String phoneNumber;
  final String? userId;
  final String? token;
  OtpPageExtra({
    required this.email,
    required this.prevPage,
    required this.phoneNumber,
    this.userId,
    this.token,
    required this.isByEmail,
  });
}
