import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_entity.dart';
import 'package:adot_mobile/features/quiz/presentation/pages/quiz_score_page.dart';
import 'package:adot_mobile/features/quiz/presentation/widget/quiz_shimmer.dart';
import 'package:adot_mobile/features/quiz/presentation/widget/quiz_tab.dart';
import 'package:adot_mobile/features/settings/domain/usecases/update_user_profile_usecase.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/setting_bloc/setting_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz/quiz_bloc.dart';
import 'package:adot_mobile/features/quiz/presentation/widget/question_description.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({Key? key}) : super(key: key);

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> with TickerProviderStateMixin {
  int currentQuestionIndex = 0;
  int correctAnswersCount = 0;
  late TabController questionExplanationController;
  Map<int, int?> answeredQuestions =
      {}; // Map to keep track of selected answers for each question
  Map<int, bool> wrongAnswers =
      {}; // Map to track if a wrong answer was selected

  @override
  void initState() {
    super.initState();
    questionExplanationController = TabController(length: 2, vsync: this);
    questionExplanationController.addListener(() {
      setState(() {});
    });
  }

  int getAnswerIndex(String choice) {
    if (choice == "choiceA") {
      return 0;
    } else if (choice == "choiceB") {
      return 1;
    } else if (choice == "choiceC") {
      return 2;
    } else {
      return 3;
    }
  }

  void selectAnswer(int index, QuizEntity quiz) {
    if (answeredQuestions.containsKey(currentQuestionIndex)) {
      return; // Do nothing if the question is already answered
    }

    bool isCorrect =
        index == getAnswerIndex(quiz.questions[currentQuestionIndex].answer);
    setState(() {
      answeredQuestions[currentQuestionIndex] = index;
      wrongAnswers[currentQuestionIndex] = !isCorrect;
      if (isCorrect) {
        correctAnswersCount++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<QuizBloc, QuizState>(
        builder: (context, state) {
          if (state is QuizLoaded) {
            return Padding(
              padding: const EdgeInsets.only(
                  top: 50.0, left: 20, right: 20, bottom: 20),
              child: Column(
                children: [
                  SizedBox(
                    height: 3,
                    child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: state.quiz.questions.length,
                      itemBuilder: ((context, index) => Container(
                            decoration: BoxDecoration(
                              color: index <= currentQuestionIndex
                                  ? Colors.black
                                  : ThemeColors.quizProgressTransparent,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            width: 30,
                          )),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        QuizTab(
                          selected: questionExplanationController.index == 0,
                          text: "question".tr(),
                          onPressed: () {
                            setState(() {
                              questionExplanationController.animateTo(0);
                            });
                          },
                        ),
                        QuizTab(
                          selected: questionExplanationController.index == 1,
                          text: "explanation".tr(),
                          onPressed: () {
                            setState(() {
                              questionExplanationController.animateTo(1);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: questionExplanationController,
                      children: [
                        Column(
                          children: <Widget>[
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: ThemeColors.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                state.quiz.questions[currentQuestionIndex]
                                    .question
                                    .trim(),
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Expanded(
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: state
                                    .quiz
                                    .questions[currentQuestionIndex]
                                    .choices
                                    .ch
                                    .length,
                                itemBuilder: (context, index) {
                                  bool isCorrect = index ==
                                      getAnswerIndex(state
                                          .quiz
                                          .questions[currentQuestionIndex]
                                          .answer);
                                  bool isSelected =
                                      answeredQuestions[currentQuestionIndex] ==
                                          index;
                                  bool showCorrectAnswer =
                                      wrongAnswers[currentQuestionIndex] ??
                                          false;

                                  Color backgroundColor;
                                  Icon? answerIcon;

                                  if (isSelected) {
                                    if (isCorrect) {
                                      backgroundColor =
                                          ThemeColors.quizCorrectAnswer;
                                      answerIcon = const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 30,
                                      );
                                    } else {
                                      backgroundColor =
                                          ThemeColors.quizWrongAnswer;
                                      answerIcon = const Icon(
                                        Icons.close,
                                        color: Colors.white,
                                        size: 30,
                                      );
                                    }
                                  } else if (showCorrectAnswer && isCorrect) {
                                    backgroundColor = ThemeColors
                                        .quizCorrectAnswer; // Highlight the correct answer
                                  } else {
                                    backgroundColor =
                                        ThemeColors.quizChoiceBackgroundColor;
                                  }

                                  return GestureDetector(
                                    onTap: () =>
                                        selectAnswer(index, state.quiz),
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      decoration: BoxDecoration(
                                        color: backgroundColor,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                  padding:
                                                      const EdgeInsets.all(14),
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                          color: ThemeColors
                                                              .primary)),
                                                  child: Text(
                                                      index.toString().tr(),
                                                      style: GoogleFonts.inter(
                                                        fontSize: 14,
                                                        color: ThemeColors
                                                            .questionText,
                                                      ))),
                                              const SizedBox(width: 8),
                                              SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width -
                                                    160,
                                                child: Text(
                                                  state
                                                      .quiz
                                                      .questions[
                                                          currentQuestionIndex]
                                                      .choices
                                                      .ch[index]
                                                      .trim(),
                                                  style: GoogleFonts.inter(
                                                    fontSize: 14,
                                                    color: ThemeColors
                                                        .questionText,
                                                  ),
                                                  maxLines: null,
                                                ),
                                              ),
                                            ],
                                          ),
                                          if (answerIcon != null) answerIcon,
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                        QuestionDescription(
                          displayAnswer: answeredQuestions
                              .containsKey(currentQuestionIndex),
                          imageUrl: state.quiz.questions[currentQuestionIndex]
                              .explanationImage,
                          description: state
                              .quiz.questions[currentQuestionIndex].explanation,
                          correctChoice: getAnswerIndex(state
                              .quiz.questions[currentQuestionIndex].answer),
                          answer: state.quiz.questions[currentQuestionIndex]
                                  .choices.ch[
                              getAnswerIndex(state.quiz
                                  .questions[currentQuestionIndex].answer)],
                        )
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${currentQuestionIndex + 1} ${"of".tr()} ${state.quiz.questions.length} ${"questions".tr()}",
                        style: GoogleFonts.poppins(
                            color: ThemeColors.numberOfQuestionsColor,
                            fontSize: 13),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              if (currentQuestionIndex > 0) {
                                setState(() {
                                  currentQuestionIndex--;
                                });
                              }
                            },
                            icon: const Icon(Icons.arrow_back,
                                color: ThemeColors.primary, size: 30),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: () {
                              if (currentQuestionIndex <
                                  state.quiz.questions.length - 1) {
                                setState(() {
                                  currentQuestionIndex++;
                                });
                              } else {
                                int icons = ((3 *
                                        correctAnswersCount /
                                        state.quiz.questions.length))
                                    .round();
                                String accuracy = ((correctAnswersCount /
                                            state.quiz.questions.length) *
                                        100)
                                    .round()
                                    .toString();

                                context.read<SettingBloc>().add(
                                    UpdateSettingEvent(UserParams(
                                        score: correctAnswersCount)));
                                context.pushReplacement(
                                    RouteNames.quizScoreRoute,
                                    extra: QuizScoreExtra(
                                      totalQuestions: state
                                          .quiz.questions.length
                                          .toString(),
                                      totalScore:
                                          correctAnswersCount.toString(),
                                      accuracy: accuracy,
                                      icons: icons,
                                    ));
                              }
                            },
                            icon: const Icon(
                              Icons.arrow_forward,
                              color: ThemeColors.primary,
                              size: 30,
                            ),
                          ),
                        ],
                      )
                    ],
                  )
                ],
              ),
            );
          } else {
            return QuizShimmer();
          }
        },
      ),
    );
  }
}
