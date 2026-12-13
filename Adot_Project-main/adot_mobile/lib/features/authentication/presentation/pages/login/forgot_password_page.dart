import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/utils/validations.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/forget_password/forget_password_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/pages/sign_up/otp_page.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_loading_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_text_input.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_header_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/custom_phone_number_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController _phoneNumberController = TextEditingController();
  final _emailController = TextEditingController();
  bool emailForget = false;

  @override
  void dispose() {
    // Dispose of the controller to prevent memory leaks
    _phoneNumberController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  final formKey = GlobalKey<FormState>();
  // Function to handle form submission
  void _submitForm() {
    // Get the phone number from the controller
    print(_phoneNumberController.text.trim());
    final phoneNumber = _phoneNumberController.text.trim();
    if (emailForget && !formKey.currentState!.validate()) {
      return;
      // Perform validation if needed
    }
    if (!emailForget && phoneNumber.isEmpty) {
      // Handle validation error (e.g., show an error message)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('enterCorrectNum'.tr()),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    context.read<ForgetPasswordBloc>().add(SendOtpButtonEvent(
        phoneNumber: phoneNumber,
        email: _emailController.text,
        isByEmail: emailForget));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.backgroundColor,
      body: BlocListener<ForgetPasswordBloc, ForgetPasswordState>(
        listener: (context, state) {
          if (state is SendOtpFailState) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.errorMessage)));
          } else if (state is SendOtpSuccessState) {
            context.push(RouteNames.otpRoute,
                extra: OtpPageExtra(
                    phoneNumber: _phoneNumberController.text.trim(),
                    prevPage: RouteNames.forgotPasswordRoute,
                    email: _emailController.text.trim(),
                    isByEmail: emailForget));
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Header(
                  topText: "Adot",
                  bottomText: "",
                  logoImagePath: AppImages.signUpImage,
                  showBackButton: true,
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  "forgotPassword".tr(),
                  style: const TextStyle(
                    color: ThemeColors.primary,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                emailForget
                    ? Form(
                        key: formKey,
                        child: CustomTextInput(
                          headerText: "email".tr(),
                          isRequired: false,
                          hintText: "emailPlaceholder".tr(),
                          textEditingController: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validation: validateEmail2,
                        ),
                      )
                    : CustomPhoneNumberWidget(
                        phoneNumberController: _phoneNumberController),
                // const SizedBox(
                //   height: 10,
                // ),
                Row(
                  children: [
                    Checkbox(
                      value: emailForget,
                      onChanged: (value) {
                        emailForget = value!;
                        setState(() {});
                      },
                      activeColor: ThemeColors.primary,
                    ),
                    Text(
                      "forgetWithEmail".tr(),
                      style: GoogleFonts.inter(
                          color:
                              emailForget ? ThemeColors.primary : Colors.black,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                BlocBuilder<ForgetPasswordBloc, ForgetPasswordState>(
                  builder: (context, state) {
                    if (state is SendOtpLoadingState) {
                      return CustomLoadingButtonWidget();
                    }
                    return CustomButtonWidget(
                      buttonText: "sendOTP".tr(),
                      onPressed: _submitForm,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
