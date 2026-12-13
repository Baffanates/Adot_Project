import 'dart:ui';

import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/widgets/custom_image_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionDescription extends StatelessWidget {
  final String imageUrl;
  final String description;
  final int correctChoice;
  final String answer;
  final bool displayAnswer;

  const QuestionDescription({
    super.key,
    required this.imageUrl,
    required this.description,
    required this.correctChoice,
    required this.answer,
    required this.displayAnswer,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return ImageFiltered(
      imageFilter: ImageFilter.blur(
          sigmaX: displayAnswer ? 0 : 4, sigmaY: displayAnswer ? 0 : 4),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: ThemeColors.quizChoiceBackgroundColor),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: ThemeColors.primary),
                      child: Text(correctChoice.toString().tr(),
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 18,
                          )),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(answer.trim(),
                          style: GoogleFonts.inter(
                            color: ThemeColors.questionText,
                            fontSize: 18,
                          )),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                CustomImageWidget(
                  imageUrl: imageUrl,
                  height: height * 0.3,
                  width: width,
                  borderRadius: 5,
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  description.trim(),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                      color: ThemeColors.questionText,
                      fontSize: 14,
                      fontWeight: FontWeight.w300),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
