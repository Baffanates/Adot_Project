import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/change_password_usecase.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/change_password_bloc/change_password_bloc_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/log_in/log_in_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/login.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/authentication_text_field.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class PasswordChange extends StatelessWidget {
  final PasswordChangeExtra extra;
  const PasswordChange({required this.extra, super.key});

  @override
  Widget build(BuildContext context) {
    final passwordTextEditingController = TextEditingController();
    return BlocListener<ChangePasswordBlocBloc, ChangePasswordBlocState>(
      listener: (context, state) {
        if (state is ChangePasswordBlocSuccessState) {
          context.go(RouteNames.pastExperienceRoute);
        }
        if (state is ChangePasswordBlocErrorState) {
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
                'Change Password',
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
              BlocBuilder<ChangePasswordBlocBloc, ChangePasswordBlocState>(
                builder: (context, state) {
                  if (state is ChangePasswordBlocLoadingState) {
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
                        LoginSuccess loginState =
                            context.read<LoginBloc>().state as LoginSuccess;
                        context.read<ChangePasswordBlocBloc>().add(
                            ChangePasswordEventImplemeted(
                                param: ChangePasswordParam(
                                    email: extra.email,
                                    password:
                                        passwordTextEditingController.text,
                                    token: loginState.loginEntity.token)));
                      },
                      child: Text(
                        'Finish',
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

class PasswordChangeExtra {
  final String email;
  final String password;
  const PasswordChangeExtra({required this.email,required this.password});
}
