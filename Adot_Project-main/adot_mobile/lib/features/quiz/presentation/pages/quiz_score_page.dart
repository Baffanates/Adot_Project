import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/quiz/presentation/widget/quiz_accuracy_display.dart';
import 'package:adot_mobile/features/quiz/presentation/widget/quiz_coin_display.dart';
import 'package:adot_mobile/features/quiz/presentation/widget/quiz_star_icon.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/setting_bloc/setting_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizScorePage extends StatefulWidget {
  QuizScoreExtra extra;

  QuizScorePage({
    Key? key,
    required this.extra,
  }) : super(key: key);

  @override
  State<QuizScorePage> createState() => _QuizScorePageState();
}

class _QuizScorePageState extends State<QuizScorePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.lightPrimary,
      body: Stack(
        children: [
          Image.asset(
            AppImages.quiz_celebration,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 100),
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.15),
                  child: Image.asset(
                    context.locale.languageCode == "am"
                        ? AppImages.quizCompleteAmharic
                        : AppImages.quiz_complete,
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                QuizStarIcon(
                  star: widget.extra.icons,
                ),
                const SizedBox(
                  height: 50,
                ),
                Text(
                  'yourScore'.tr(),
                  style: GoogleFonts.ubuntu(fontSize: 20),
                ),
                Text(
                    '${widget.extra.totalScore} ${"outOf".tr()} ${widget.extra.totalQuestions}',
                    style: GoogleFonts.poppins(
                        fontSize: 64, fontWeight: FontWeight.bold)),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  'greatAchievement'.tr(),
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w200, fontSize: 15),
                ),
                const SizedBox(
                  height: 50,
                ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      BlocBuilder<SettingBloc, SettingState>(
                        builder: (context, state) {
                          if (state is SettingLoaded) {
                            return QuizCoinDisplay(
                                gain: state.score!,
                                text: 'totalCoins'.tr(),
                                icon: AppImages.quiz_strike,
                                backgroundColor: ThemeColors.primary);
                          }
                          return Container();
                        },
                      ),
                      QuizAccuracyDisplay(
                          gain: "${widget.extra.accuracy}%",
                          text: 'amazing'.tr(),
                          icon: AppImages.quiz_target,
                          backgroundColor: ThemeColors.appOrangeColor),
                    ]),
                const SizedBox(
                  height: 50,
                ),
                MaterialButton(
                  onPressed: () {
                    context.go(RouteNames.homePageRoute);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    width: MediaQuery.of(context).size.width * 0.8,
                    decoration: BoxDecoration(
                      color: ThemeColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        'finishButton'.tr(),
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                            fontSize: 18),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class QuizScoreExtra {
  String totalScore;
  String totalQuestions;
  String accuracy;
  int icons;

  QuizScoreExtra(
      {required this.totalScore,
      required this.totalQuestions,
      required this.accuracy,
      required this.icons});
}
