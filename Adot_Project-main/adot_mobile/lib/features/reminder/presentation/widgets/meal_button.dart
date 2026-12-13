import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MealButton extends StatelessWidget {
  MealButton(
      {super.key,
      required this.isSelected,
      required this.onPressed,
      required this.text});

  final bool isSelected;

  VoidCallback onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width * 0.4;
    var height = MediaQuery.of(context).size.height * 0.05;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: isSelected ? ThemeColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(10.0), // Adjust the border radius as needed
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 2,
              offset: Offset(0, 2), // changes position of shadow
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: isSelected ? Colors.white : ThemeColors.primary
            ),
          ),
        ),
      ),
    );
  }
}
