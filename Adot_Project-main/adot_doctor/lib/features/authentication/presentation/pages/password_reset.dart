import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/reset_password_bloc/reset_password_bloc_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/login.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/authentication_text_field.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

class PasswordReset extends StatelessWidget {
  final PasswordResetExtra extra;
  const PasswordReset({required this.extra, super.key});

  @override
  Widget build(BuildContext context) {
    final passwordTextEditingController = TextEditingController();
    return BlocListener<ResetPasswordBlocBloc, ResetPasswordBlocState>(
      listener: (context, state) {
        if (state is ResetPasswordBlocSuccessState) {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => Login()));
        }
        if (state is ResetPasswordBlocErrorState) {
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
                'Reset Password',
                style: CustomTextStyle.titleBlack,
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Enter your new password",
                style: CustomTextStyle.bodyGray,
              ),
              const SizedBox(height: 50),
              AuthenticationTextField(
                  hintText: "Password",
                  isPasswordField: true,
                  textEditingController: passwordTextEditingController,
                  validation: () => {}),
              Expanded(child: SizedBox()),
              BlocBuilder<ResetPasswordBlocBloc, ResetPasswordBlocState>(
                builder: (context, state) {
                  if (state is ResetPasswordBlocLoadingState) {
                    return SubmitButton(
                        onpressed: () {},
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ));
                  }
                  return SubmitButton(
                      onpressed: () {
                        if (passwordTextEditingController.text.isEmpty &&
                            passwordTextEditingController.text.length < 4) {
                          Fluttertoast.showToast(
                              msg: "Password must be at least 4 characters",
                              toastLength: Toast.LENGTH_SHORT,
                              gravity: ToastGravity.TOP,
                              timeInSecForIosWeb: 1,
                              backgroundColor: ThemeColors.primary,
                              textColor: Colors.white,
                              fontSize: 16.0);
                          return;
                        }
                        context.read<ResetPasswordBlocBloc>().add(
                            ResetPasswordEventImplemeted(
                                email: extra.email,
                                newPassword:
                                    passwordTextEditingController.text));
                      },
                      child: Text(
                        'Next',
                        style: CustomTextStyle.nextStyle,
                      ));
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

class PasswordResetExtra {
  final String email;
  const PasswordResetExtra({required this.email});
}
