import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizDisplayRow extends StatelessWidget {
  final String image;
  final String text;

  QuizDisplayRow({required this.image, required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          image,
          height: 36,
          width: 36,
        ),
        SizedBox(
          width: 5,
        ),
        Text(text,
            style: GoogleFonts.inter(
                fontSize: 16, color: ThemeColors.quizIntroTextColor))
      ],
    );
  }
}
