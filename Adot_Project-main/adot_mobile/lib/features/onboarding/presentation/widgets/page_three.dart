import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_button_widget.dart';
import 'package:adot_mobile/features/onboarding/presentation/widgets/onboarding_image.dart';
import 'package:adot_mobile/features/onboarding/presentation/widgets/top_part.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class PageThree extends StatelessWidget {
  const PageThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
            flex: 8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopPart(
                  txtColor: ThemeColors.primary,
                  skipColor: ThemeColors.primary,
                  displaySkip: false,
                ),
                OnboardingImage(path: AppImages.insightOn),
                Padding(
                  padding: const EdgeInsets.only(left: 20, top: 40),
                  child: Text(
                    "insightsTitle".tr(),
                    style: GoogleFonts.playfairDisplay(
                        fontSize: 40,
                        color: Color(0xff975BB2),
                        fontWeight: FontWeight.w900),
                  ),
                ),
                Padding(
                    padding: EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Text(
                      "insightsDescription".tr(),
                      style: GoogleFonts.inter(),
                    )),
                Container(
                  margin: EdgeInsets.only(top: 40, left: 20, right: 20),
                  child: CustomButtonWidget(
                    buttonText: "getStartedButton".tr(),
                    onPressed: () {
                      UserSimplePrefernce.setOnBoardingStatus();
                      context.go(RouteNames.signupRoute);
                    },
                  ),
                ),
              ],
            )),
      ],
    );
  }
}
