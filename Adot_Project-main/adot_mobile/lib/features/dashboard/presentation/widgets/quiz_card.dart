import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz_category/quiz_category_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizCard extends StatelessWidget {
  const QuizCard({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return BlocBuilder<QuizCategoryBloc, QuizCategoryState>(
      builder: (context, state) {
        if (state is QuizCategoryLoaded) {
          return GestureDetector(
            onTap: () {
              context.push(RouteNames.quizIntroRoute,
                  extra: state.quizCategoryEntity.id);
            },
            child: Container(
              width: width * 0.3,
              decoration: BoxDecoration(
                  color: ThemeColors.quizCardHomePage,
                  borderRadius: BorderRadius.circular(15)),
              margin: const EdgeInsets.all(5),
              padding: const EdgeInsets.all(10),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      state.quizCategoryEntity.title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                    Text(
                      'quiz'.tr(),
                      style: GoogleFonts.inter(
                          fontSize: 36,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                  ]),
            ),
          );
        }
        return Container();
      },
    );
  }
}
