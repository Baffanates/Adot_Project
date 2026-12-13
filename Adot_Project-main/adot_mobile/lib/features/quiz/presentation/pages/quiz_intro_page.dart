import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz/quiz_bloc.dart';
import 'package:adot_mobile/features/quiz/presentation/widget/quiz_display_row.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/setting_bloc/setting_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizIntroPage extends StatefulWidget {
  QuizParams params;
  QuizIntroPage({
    super.key,
    required this.params,
  });

  @override
  State<QuizIntroPage> createState() => _QuizIntroPageState();
}

class _QuizIntroPageState extends State<QuizIntroPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(
        icon: const Icon(
          Icons.arrow_back,
          color: ThemeColors.quizIntroTextColor,
        ),
        onPressed: () => context.pop(),
      )),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 10),
          child: Column(
            children: [
              BlocBuilder<SettingBloc, SettingState>(
                builder: (context, state) {
                  if (state is SettingLoaded) {
                    return Text('${"hello".tr()} ${state.firstName} 👋',
                        style: GoogleFonts.inter(
                            fontSize: 32,
                            color: Colors.grey,
                            fontStyle: FontStyle.italic));
                  }
                  return Container();
                },
              ),
              const SizedBox(
                height: 10,
              ),
              Text("quizWelcome".tr(),
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    color: ThemeColors.quizIntroTextColor,
                  )),
              const SizedBox(
                height: 30,
              ),
              Text(
                "discoverQuiz".tr(),
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                    fontSize: 20, color: ThemeColors.quizIntroTextColor),
              ),
              const SizedBox(
                height: 50,
              ),
              Text(
                "whyYouShouldTake".tr(),
                style: GoogleFonts.inter(
                    fontSize: 20, color: ThemeColors.quizIntroTextColor),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                decoration: BoxDecoration(
                    color: ThemeColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                  child: Column(children: [
                    QuizDisplayRow(
                        image: AppImages.quiz_bulb, text: "gainInsights".tr()),
                    const SizedBox(
                      height: 5,
                    ),
                    // QuizDisplayRow(
                    //     image: AppImages.quiz_chart,
                    //     text: "trackProgress".tr()),
                    // const SizedBox(
                    //   height: 5,
                    // ),
                    QuizDisplayRow(
                        image: AppImages.quiz_info, text: "testKnowledge".tr()),
                    const SizedBox(
                      height: 20,
                    ),
                    MaterialButton(
                      onPressed: () {
                        context.push(RouteNames.quizRoute);
                        context.read<QuizBloc>().add(GetQuizEvent(
                                params: QuizParams(
                              topicId: widget.params.topicId,
                            )));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            color: ThemeColors.primary,
                            borderRadius: BorderRadius.circular(20)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 10),
                        child: Text("startNow".tr(),
                            style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500)),
                      ),
                    )
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
