import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QueryNotFound extends StatelessWidget {
  const QueryNotFound({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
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
                  child: Image.asset(AppImages.notfound)),
              const SizedBox(height: 16),
              Text(
                "notFound".tr(),
                style: GoogleFonts.inter(
                  fontSize: 18,
                  color: ThemeColors.waterMarkColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "keywordNotFound".tr(),
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: ThemeColors.notFoundColor,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
