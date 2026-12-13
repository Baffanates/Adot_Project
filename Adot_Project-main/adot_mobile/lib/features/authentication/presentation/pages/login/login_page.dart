
import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/log_in/log_in_bloc.dart';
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

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // Dispose of the controllers to prevent memory leaks
    _phoneNumberController.dispose();
    _passwordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // Function to handle form submission
  void _submitForm() {
    if (formKey.currentState!.validate()) {
      context.read<LoginBloc>().add(LoginEvent(
            loginParams: LoginParams(
                phoneNumber: _phoneNumberController.text.trim(),
                email: _emailController.text.trim(),
                password: _passwordController.text.trim(),
                isByEmail: emailLogin),
          ));
    }
  }

  void _forgotPassword() {
    context.push(RouteNames.forgotPasswordRoute);
  }

  bool emailLogin = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.backgroundColor,
      body: BlocListener<LoginBloc, LoginFormState>(
        listener: (context, state) {
          if (state is LoginFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                duration: const Duration(seconds: 2),
              ),
            );
          } else if (state is LoginSuccess) {
            context.go(RouteNames.homePageRoute);
          }
        },
        child: SafeArea(
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 30,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Header(
                    topText: "Adot",
                    bottomText: "login".tr(),
                    logoImagePath: AppImages.signUpImage,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      !emailLogin
                          ? CustomPhoneNumberWidget(
                              phoneNumberController: _phoneNumberController)
                          : CustomTextInput(
                              headerText: "email".tr(),
                              isRequired: false,
                              hintText: "emailPlaceholder".tr(),
                              textEditingController: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              validation: (value) => null,
                            ),
                      CustomTextInput(
                        headerText: "passwordLabel".tr(),
                        isRequired: false,
                        hintText: "passwordPlaceholder".tr(),
                        icon: const Icon(Icons.lock_outline),
                        obscureText: true,
                        isPasswordField: true,
                        textEditingController: _passwordController,
                        validation: (value) => null,
                      ),
                      Row(
                        children: [
                          Checkbox(
                            value: emailLogin,
                            onChanged: (value) {
                              emailLogin = value!;
                              setState(() {});
                            },
                            activeColor: ThemeColors.primary,
                          ),
                          Text(
                            'loginWithEmail'.tr(),
                            style: GoogleFonts.inter(
                                color: emailLogin
                                    ? ThemeColors.primary
                                    : Colors.black,
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: _forgotPassword,
                        child: Text(
                          "${"forgotPassword".tr()}?",
                          style: GoogleFonts.inter(
                              color: ThemeColors.primary,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  BlocBuilder<LoginBloc, LoginFormState>(
                    builder: (context, state) {
                      if (state is LoginLoading) {
                        return CustomLoadingButtonWidget();
                      }
                      return CustomButtonWidget(
                        buttonText: 'loginButton'.tr(),
                        onPressed: _submitForm,
                      );
                    },
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "dontHaveAccount".tr(),
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: ThemeColors.termsAndConditionsColor,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          context.go(RouteNames.signupRoute);
                        },
                        child: Text(
                          "signup".tr(),
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: ThemeColors.primary,
                          ),
                        ),
                      ),
                    ],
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
