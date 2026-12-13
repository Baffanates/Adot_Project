import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizAccuracyDisplay extends StatelessWidget {
  Color backgroundColor;
  String icon;
  String text;
  String gain;
  QuizAccuracyDisplay(
      {required this.gain,
      required this.text,
      required this.icon,
      required this.backgroundColor,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              text,
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 15),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              width: 130,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(icon, height: 30),
                  SizedBox(
                    width: 10,
                  ),
                  Text(gain.toString(),
                      style: GoogleFonts.poppins(
                          fontSize: 24, color: backgroundColor)),
                ],
              ),
            ),
          ],
        ));
  }
}
