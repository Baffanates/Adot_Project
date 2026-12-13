
import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class FinishSignUpDialog extends StatefulWidget {
  const FinishSignUpDialog({
    super.key,
  });

  @override
  State<FinishSignUpDialog> createState() => _FinishSignUpDialogState();
}

class _FinishSignUpDialogState extends State<FinishSignUpDialog> {
  @override
  Widget build(BuildContext innerContext) {
    return AlertDialog(
      content: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(AppImages.onboarding),
          Text(
            "Congratulations",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
                color: Colors.black,
                fontWeight: FontWeight.w500,
                fontSize: 17),
          ),
          const SizedBox(
            height: 5,
          ),
          Text(
            "You have completed all the necessary steps to compete your profile",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
                color: ThemeColors.grey,
                fontWeight: FontWeight.w400,
                fontSize: 16),
          ),
          TextButton(
              onPressed: () {
                Navigator.of(innerContext).pop();
                context.go(RouteNames.homeRoute);
              }, 
              child: Text(
                "Go to home",
                style: GoogleFonts.inter(color: ThemeColors.primary),
              ))
        ],
      ),
    );
  }
}