import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/utils/validations.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_loading_button_widget.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_text_input.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_header_widget.dart';
import 'package:adot_mobile/features/settings/domain/usecases/change_password_usecase.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/change_password_bloc/change_password_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final TextEditingController _currentPasswordEditingController =
      TextEditingController();
  final TextEditingController _newPasswordEditingController =
      TextEditingController();
  final TextEditingController _confirmPasswrdEditingController =
      TextEditingController();
  @override
  void dispose() {
    // Dispose of the controllers to prevent memory leaks
    _currentPasswordEditingController.dispose();
    _newPasswordEditingController.dispose();
    _confirmPasswrdEditingController.dispose();
    super.dispose();
  }

  void _submitForm() {
    final currentPassword = _currentPasswordEditingController.text;
    final newPassword = _newPasswordEditingController.text;
    final confirmPassword = _confirmPasswrdEditingController.text;

    if (currentPassword.isEmpty ||
        newPassword.isEmpty ||
        confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('pleaseFillInAllRequiredFields'.tr()),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    if (newPassword != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('newPasswordAndConfirmMustBeSame'.tr()),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    context.read<ChangePasswordBloc>().add(ChangePassword(ChangePasswordParams(
        oldPassword: currentPassword, newPassword: newPassword)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: BlocConsumer<ChangePasswordBloc, ChangePasswordState>(
            listener: (context, state) {
              if (state is ChangePasswordLoaded) {
                context.go(RouteNames.loginRoute);
              } else if (state is ChangePasswordLoadingFailed) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('passwordChangingFailed'.tr()),
                    duration: Duration(seconds: 2),
                  ),
                );
              }
            },
            builder: (context, state) {
              return Container(
                padding: const EdgeInsets.all(30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Header(
                      showBackButton: true,
                      topText: "",
                      bottomText: "changePassword".tr(),
                      logoImagePath: "assets/images/authentication/signup.png",
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    CustomTextInput(
                      headerText: "currentPasswordHeader".tr(),
                      isRequired: false,
                      hintText: "currentPasswordHint".tr(),
                      icon: const Icon(Icons.lock),
                      obscureText: true,
                      isPasswordField: true,
                      textEditingController: _currentPasswordEditingController,
                      validation: validatePassword,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomTextInput(
                      headerText: "newPasswordHeader".tr(),
                      isRequired: false,
                      hintText: "newPasswordHint".tr(),
                      icon: const Icon(Icons.lock),
                      obscureText: true,
                      isPasswordField: true,
                      textEditingController: _newPasswordEditingController,
                      validation: validatePassword,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomTextInput(
                      headerText: "confirmNewPasswordHeader".tr(),
                      isRequired: false,
                      hintText: "confirmNewPasswordHint".tr(),
                      icon: const Icon(Icons.lock),
                      obscureText: true,
                      isPasswordField: true,
                      textEditingController: _confirmPasswrdEditingController,
                      validation: validatePassword,
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    BlocBuilder<ChangePasswordBloc, ChangePasswordState>(
                      builder: (context, state) {
                        if (state is ChangePasswordLoading) {
                          return CustomLoadingButtonWidget();
                        }
                        return CustomButtonWidget(
                          buttonText: "submitButtonText".tr(),
                          onPressed: _submitForm,
                        );
                      },
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
