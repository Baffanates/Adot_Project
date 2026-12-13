import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Header extends StatelessWidget {
  final String topText;
  final String? bottomText; // Make bottomText nullable
  final String logoImagePath;

  final bool showBackButton;

  Header({
    required this.topText,
    this.bottomText, // Make bottomText nullable
    required this.logoImagePath,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    var logoWidth = MediaQuery.of(context).size.width * 0.3;
    var logoHeight = MediaQuery.of(context).size.height * 0.2;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 200,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showBackButton)
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: GestureDetector(
                    child: const Icon(
                      Icons.arrow_back,
                    ),
                    onTap: () {
                      context.pop();
                    },
                  ),
                ),
              if (topText != '')
                Text(
                  topText,
                  style: const TextStyle(
                      fontFamily: 'Miama',
                      height: 0.6,
                      fontSize: 120.0,
                      color: ThemeColors.primary,
                      fontStyle: FontStyle.italic),
                ),
              if (bottomText != null &&
                  bottomText!.isNotEmpty) // Conditionally show bottomText
                Text(
                  softWrap: true,
                  bottomText!,
                  style: GoogleFonts.inter(
                      fontSize: 40.0,
                      color: ThemeColors.primary,
                      fontWeight: FontWeight.bold),
                ),
            ],
          ),
        ),
        SizedBox(
          width: logoWidth,
          height: logoHeight,
          child: Image.asset(logoImagePath),
        ),
      ],
    );
  }
}
