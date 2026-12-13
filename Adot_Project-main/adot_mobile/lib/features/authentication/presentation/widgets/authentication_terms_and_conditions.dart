import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class TermsAndConditions extends StatelessWidget {
  const TermsAndConditions({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          WidgetSpan(
            child: GestureDetector(
              onTap: null,
              child: Text(
                "agreeToTerms".tr(),
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: ThemeColors.termsAndConditionsColor,
                ),
              ),
            ),
          ),
          WidgetSpan(
            child: GestureDetector(
              child: Text(
                "termsAndConditions".tr(),
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: ThemeColors.primary,
                ),
              ),
              onTap: () {
                context.push(RouteNames.termsAndConditionsRoute);
              },
            ),
          ),
          WidgetSpan(
            child: GestureDetector(
              onTap: null,
              child: Text(
                "and".tr(),
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: ThemeColors.termsAndConditionsColor,
                ),
              ),
            ),
          ),
          WidgetSpan(
            child: GestureDetector(
              child: Text(
                "privacyPolicy".tr(),
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: ThemeColors.primary,
                ),
              ),
              onTap: () {
                context.push(RouteNames.privacyPolicyRoute);
              },
            ),
          ),
        ],
      ),
    );
  }
}
