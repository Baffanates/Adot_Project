import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoadingError extends StatelessWidget {
  final String txt;
  final double height;
  final double width;

  const LoadingError({
    Key? key,
    required this.txt,
    required this.height,
    required this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        // mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: width,
            child: Opacity(
              opacity: 0.5, // Adjust the opacity of the image
              child: Image.asset(
                AppImages.loadingError,
                height: height,
                width: width,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Opacity(
            opacity: 0.5, // Adjust the opacity of the text
            child: Text(
              txt,
              style: GoogleFonts.inter(
                fontSize: 18,
                color: Color.fromRGBO(
                  ThemeColors.waterMarkColor.red,
                  ThemeColors.waterMarkColor.green,
                  ThemeColors.waterMarkColor.blue,
                  0.7, // Opacity (0.5 for 50% opacity)
                ),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
