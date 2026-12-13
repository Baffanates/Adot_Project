import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButtonWidget extends StatefulWidget {
  CustomButtonWidget({
    super.key,
    required this.buttonText,
    required this.onPressed,
  });
  String buttonText;
  Function onPressed;

  @override
  State<CustomButtonWidget> createState() => _CustomButtonWidgetState();
}

class _CustomButtonWidgetState extends State<CustomButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => widget.onPressed(),
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all<Color>(ThemeColors.primary),
        minimumSize: MaterialStateProperty.all<Size>(
          const Size(double.infinity, 50.0), // Width and height of the button
        ),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(10.0), // Adjust the radius as needed
          ),
        ),
      ),
      child: Text(
        widget.buttonText,
        style:
            GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500),
      ),
    );
  }
}
