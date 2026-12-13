import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SingleContractionTimer extends StatefulWidget {
  SingleContractionTimer({
    super.key,
    required this.timerText,
    required this.date,
  });
  String timerText;
  String date;

  @override
  State<SingleContractionTimer> createState() => _SingleContractionTimerState();
}

class _SingleContractionTimerState extends State<SingleContractionTimer> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Icon(
                Icons.timer,
                color: ThemeColors.primary,
              ),
              const SizedBox(
                width: 8,
              ),
              Text(
                widget.timerText,
                style: GoogleFonts.inter(
                    fontSize: 19, fontWeight: FontWeight.w400),
              ),
            ],
          ),
          Text(
            widget.date,
            style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: Colors.black26),
          ),
        ],
      ),
    );
  }
}
