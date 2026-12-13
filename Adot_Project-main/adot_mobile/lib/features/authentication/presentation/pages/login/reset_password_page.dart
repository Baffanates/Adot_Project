import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/utils/validations.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/forget_password/forget_password_bloc.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_loading_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_text_input.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_header_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ResetPasswordPage extends StatefulWidget {
  ResetPasswordPage({super.key, required this.extra});
  ResetPasswordExtra extra;

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    // Dispose of the controllers to prevent memory leaks
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Function to handle form submission
  void _submitForm() {
    // Get the values from the controllers
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    // Perform validation if needed
    if (password.isEmpty || confirmPassword.isEmpty) {
      // Handle validation error (e.g., show an error message)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('pleaseFillRequiredFields'.tr()),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    // Perform password matching validation
    if (password != confirmPassword) {
      // Handle password mismatch error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('passwordsDoNotMatch'.tr()),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    // TODO: Implement the logic for resetting the password.
    // You can send the new password data to your backend or perform any desired actions.
    context.read<ForgetPasswordBloc>().add(ContinueToLoginPageEvent(
        phoneNumber: widget.extra.phoneNumber,
        password: password,
        email: widget.extra.email,
        isByEmail: widget.extra.isByEmail));
    // For demonstration purposes, print the new password

    // After successful password reset, you can navigate to the login page or perform other actions.
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgetPasswordBloc, ForgetPasswordState>(
      listener: (context, state) {
        if (state is ContinueToLoginFailState) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.errorMessage)));
        } else if (state is ContinueToLoginSuccesssState) {
          context.go(RouteNames.loginRoute);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: ThemeColors.backgroundColor,
          body: Container(
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Header(
                  topText: "Adot",
                  bottomText: "",
                  logoImagePath: AppImages.resetPasswordImage,
                  showBackButton: true,
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  "newPassword".tr(),
                  style: GoogleFonts.inter(
                    color: ThemeColors.primary,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                CustomTextInput(
                  headerText: "passwordLabel".tr(),
                  isRequired: false,
                  hintText: "passwordPlaceholder".tr(),
                  icon: const Icon(Icons.lock_outline),
                  obscureText: true,
                  isPasswordField: true,
                  textEditingController: _passwordController,
                  validation: validatePassword,
                ),
                const SizedBox(
                  height: 10,
                ),
                CustomTextInput(
                  headerText: "confirmPassword".tr(),
                  isRequired: false,
                  hintText: "confirmPassword".tr(),
                  icon: const Icon(Icons.lock_outline),
                  obscureText: true,
                  isPasswordField: true,
                  textEditingController: _confirmPasswordController,
                  validation: validatePassword,
                ),
                const SizedBox(
                  height: 50,
                ),
                BlocBuilder<ForgetPasswordBloc, ForgetPasswordState>(
                  builder: (context, state) {
                    if (state is ContinueToLoginLoadingState) {
                      return CustomLoadingButtonWidget();
                    }
                    return CustomButtonWidget(
                      buttonText: "continueToLogin".tr(),
                      onPressed: _submitForm,
                    );
                  },
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

class ResetPasswordExtra {
  final String phoneNumber;
  final String email;
  final bool isByEmail;
  ResetPasswordExtra(
      {required this.phoneNumber,
      required this.email,
      required this.isByEmail});
}
