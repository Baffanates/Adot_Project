import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/log_in/log_in_bloc.dart';
import 'package:adot_doctor/features/authentication/presentation/pages/change_password.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/authentication_text_field.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final emailTextEditingController = TextEditingController();
  final passwordTextEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginFormState>(
      listener: (context, state) {
        if (state is LoginFailed) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(state.errorMessage),
          ));
        } else if (state is LoginSuccess) {
          if (state.loginEntity.isVerified &&
              state.loginEntity.profileComplete) {
            context.go(RouteNames.homeRoute);
          } else if (state.loginEntity.isVerified &&
              !state.loginEntity.profileComplete) {
            context.go(RouteNames.fieldOfSpeciality);
          } else {
            context.go(RouteNames.changePasswordRoute,
                extra: PasswordChangeExtra(
                    email: emailTextEditingController.text,
                    password: passwordTextEditingController.text.trim()));
          }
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
                'Login into',
                style: GoogleFonts.inter(
                    fontSize: 22, fontWeight: FontWeight.w500),
              ),
              Text(
                'your account',
                style: GoogleFonts.inter(
                    fontSize: 22, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 10),
              Text(
                "Please provide the credentials that the administrator gave you",
                style: GoogleFonts.inter(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                    color: ThemeColors.grey),
              ),
              const SizedBox(height: 35),
              AuthenticationTextField(
                  hintText: "Email",
                  textEditingController: emailTextEditingController,
                  validation: () => {}),
              const SizedBox(
                height: 20,
              ),
              AuthenticationTextField(
                  hintText: "Password",
                  isPasswordField: true,
                  textEditingController: passwordTextEditingController,
                  validation: () => {}),
              const SizedBox(
                height: 20,
              ),
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () {
                    context.push(RouteNames.emailEnterRoute);
                  },
                  child: Text.rich(
                    TextSpan(
                        text: "Forgot Password? ",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                        children: [
                          TextSpan(
                            text: 'Reset',
                            style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: ThemeColors.primary),
                          )
                        ]),
                  ),
                ),
              ),
              const Spacer(),
              BlocBuilder<LoginBloc, LoginFormState>(
                builder: (context, state) {
                  if (state is LoginLoading) {
                    return SubmitButton(
                        onpressed: () {},
                        child: const CircularProgressIndicator(
                            color: Colors.white));
                  }
                  return SubmitButton(
                      onpressed: () {
                        if (emailTextEditingController.text.isEmpty &&
                            passwordTextEditingController.text.isEmpty) {
                          return;
                        }
                        context.read<LoginBloc>().add(LoginEvent(
                              loginParams: LoginParams(
                                email: emailTextEditingController.text.trim(),
                                password:
                                    passwordTextEditingController.text.trim(),
                              ),
                            ));
                      },
                      child: Text(
                        "Next",
                        style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w400),
                      ));
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
