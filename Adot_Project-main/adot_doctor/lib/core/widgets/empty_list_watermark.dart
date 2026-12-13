import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EmptyListWatermark extends StatelessWidget {
  EmptyListWatermark({
    super.key,
    required this.text,
  });
  String text;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      physics: AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.only(top: height * 0.1),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                  width: width * 0.5,
                  // height: height * 0.5,
                  child: Opacity(
                      opacity: 0.5, child: Image.asset(AppImages.emptyList))),
              const SizedBox(height: 16),
              Opacity(
                opacity: 0.5,
                child: Text(
                  text,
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
        ),
      ),
    );
  }
}
