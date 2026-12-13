import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacyAndTermsWidget extends StatelessWidget {
  const PrivacyAndTermsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextButton(
            onPressed: () {
              context.push(RouteNames.privacyPolicyRoute);
            },
            child: Text(
              "privacyPolicy".tr(),
              style: GoogleFonts.inter(
                  color: Color(
                    0xffD980A6,
                  ),
                  fontSize: 16),
            )),
        TextButton(
          onPressed: () {
            context.push(RouteNames.termsAndConditionsRoute);
          },
          child: Text(
            "termsofUse".tr(),
            style: GoogleFonts.inter(color: Color(0xffD980A6), fontSize: 16),
          ),
        ),
      ],
    );
  }
}
