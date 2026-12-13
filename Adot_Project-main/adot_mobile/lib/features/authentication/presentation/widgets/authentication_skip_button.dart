import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomSkipButton extends StatelessWidget {
  const CustomSkipButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        context.go(RouteNames.homePageRoute);
      },
      style: ButtonStyle(
        minimumSize: MaterialStateProperty.all<Size>(
          const Size(double.infinity, 50.0), // Width and height of the button
        ),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              10.0, // Adjust the radius as needed
            ),
            side: const BorderSide(
              color: Colors.grey, // Set the border color
              width: 1.0, // Set the border width
            ),
          ),
        ),
      ),
      child: Text(
        "Skip",
        style: GoogleFonts.inter(color: ThemeColors.primary),
      ),
    );
  }
}
