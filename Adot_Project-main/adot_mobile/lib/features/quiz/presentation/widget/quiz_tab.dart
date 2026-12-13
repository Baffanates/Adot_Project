
import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizTab extends StatefulWidget {
  const QuizTab({
    Key? key,
    required this.selected,
    required this.text,
    required this.onPressed,
  }) : super(key: key);

  final bool selected;
  final String text;
  final VoidCallback onPressed;

  @override
  State<QuizTab> createState() => _QuizTabState();
}

class _QuizTabState extends State<QuizTab> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: widget.selected ? ThemeColors.primary : Colors.transparent,
            width: 2.0,
          ),
        ),
      ),
      child: TextButton(
        onPressed: widget.onPressed,
        child: Text(widget.text,
            style: GoogleFonts.poppins(
                fontSize: 16,
                color: widget.selected
                    ? ThemeColors.primary
                    : ThemeColors.questionText)),
      ),
    );
  }
}