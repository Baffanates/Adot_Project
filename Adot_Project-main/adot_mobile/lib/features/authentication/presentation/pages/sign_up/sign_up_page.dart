import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/constants/tool_tip_info.dart';
import 'package:adot_mobile/core/params/params.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/utils/validations.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/sign_up/sign_up_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/verify_otp/verify_otp_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/pages/sign_up/otp_page.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_loading_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_text_input.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_header_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_terms_and_conditions.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/custom_phone_number_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _showInfoDialog(context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("whySignUpLabel".tr()),
          content: Text(
            ToolTipInfo.whySignUpInfo,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text("close".tr()),
            ),
          ],
        );
      },
    );
  }

  bool isByEmail = false;
  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    void submitForm() async {
      if (formKey.currentState!.validate()) {
        print(_phoneNumberController.text);
        if (_phoneNumberController.text.trim().isEmpty &&
            _emailController.text.trim().isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("phoneNumberOrEmailRequired".tr()),
            ),
          );

          return;
        }

        if (_emailController.text.trim().isEmpty &&
            _phoneNumberController.text.trim().substring(0, 4) != '+251') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("phoneNumberOrEmailRequired".tr()),
            ),
          );
          return;
        }
        if (_emailController.text.trim().isNotEmpty &&
            (_phoneNumberController.text.trim().isEmpty ||
                _phoneNumberController.text.trim().substring(0, 4) != '+251')) {
          isByEmail = true;
        }
        context.read<SignUpBloc>().add(SignUpEvent(
              signUpParams: SignUpParams(
                firstName: _firstNameController.text.trim(),
                lastName: _lastNameController.text.trim(),
                phoneNumber: _phoneNumberController.text.trim(),
                email: _emailController.text.trim(),
                password: _passwordController.text.trim(),
              ),
            ));
      }
    }

    return Scaffold(
      backgroundColor: ThemeColors.backgroundColor,
      body: BlocListener<SignUpBloc, SignUpFormState>(
        listener: (context, state) {
          if (state is UserAlreadyRegistered) {
            context.read<VerifyOtpBloc>().add(ResendOtpButtonEvent(
                phoneNumber: _phoneNumberController.text.trim(),
                email: _emailController.text.trim(),
                isByEmail: isByEmail));
            context.push(RouteNames.otpRoute,
                extra: OtpPageExtra(
                  phoneNumber: _phoneNumberController.text.trim(),
                  prevPage: RouteNames.signupRoute,
                  isByEmail: isByEmail,
                  email: _emailController.text.trim(),
                ));
          }
          if (state is SignupLoaded) {
            context.push(RouteNames.otpRoute,
                extra: OtpPageExtra(
                  phoneNumber: _phoneNumberController.text.trim(),
                  email: _emailController.text.trim(),
                  isByEmail: isByEmail,
                  prevPage: RouteNames.signupRoute,
                ));
          }
          if (state is SignupFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
              ),
            );
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 30,
            ),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Header(
                      topText: "Adot",
                      bottomText: "signUpHeader".tr(),
                      logoImagePath: AppImages.signUpImage),
                  const SizedBox(
                    height: 10,
                  ),
                  CustomTextInput(
                    textEditingController: _firstNameController,
                    headerText: "firstNameLabel".tr(),
                    isRequired: true,
                    hintText: "firstNamePlaceholder".tr(),
                    validation: validateFirstName,
                  ),
                  CustomTextInput(
                    textEditingController: _lastNameController,
                    headerText: "lastNameLabel".tr(),
                    isRequired: true,
                    hintText: "lastNamePlaceholder".tr(),
                    validation: validateLastName,
                  ),
                  // CustomTextInput(
                  //   textEditingController: _phoneNumberController,
                  //   headerText: "phoneNumberLabel".tr(),
                  //   isRequired: true,
                  //   hintText: "0912321232",
                  //   keyboardType: TextInputType.number,
                  //   validation: validatePhoneNumber,
                  // ),
                  const SizedBox(
                    height: 5,
                  ),

                  CustomPhoneNumberWidget(
                      phoneNumberController: _phoneNumberController),
                  CustomTextInput(
                    textEditingController: _emailController,
                    headerText: "email".tr(),
                    isRequired: false,
                    hintText: "emailPlaceholder".tr(),
                    icon: const Icon(Icons.email_outlined),
                    maxLength: 100,
                    validation: validateEmail,
                  ),
                  CustomTextInput(
                    textEditingController: _passwordController,
                    headerText: "passwordLabel".tr(),
                    isRequired: true,
                    hintText: "passwordPlaceholder".tr(),
                    icon: const Icon(Icons.lock_outline),
                    obscureText: true,
                    isPasswordField: true,
                    validation: validatePassword,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const TermsAndConditions(),
                  const SizedBox(
                    height: 20,
                  ),
                  BlocBuilder<SignUpBloc, SignUpFormState>(
                    builder: (context, state) {
                      if (state is SignupLoading) {
                        return CustomLoadingButtonWidget();
                      }
                      return CustomButtonWidget(
                        onPressed: submitForm,
                        buttonText: "continueButton".tr(),
                      );
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "alreadySignedUpLabel".tr(),
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: ThemeColors.termsAndConditionsColor,
                        ),
                      ),
                      TextButton(
                          onPressed: () {
                            context.go(RouteNames.loginRoute);
                          },
                          child: Text(
                            "loginButton".tr(),
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: ThemeColors.primary,
                            ),
                          ))
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextButton(
                        onPressed: () => _showInfoDialog(context),
                        child: Text(
                          "whySignUpLabel".tr(),
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: ThemeColors.primary,
                          ),
                        )),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
