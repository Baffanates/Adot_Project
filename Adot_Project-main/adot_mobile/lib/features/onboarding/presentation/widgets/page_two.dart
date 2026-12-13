import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/features/onboarding/presentation/widgets/onboarding_image.dart';
import 'package:adot_mobile/features/onboarding/presentation/widgets/top_part.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PageTwo extends StatelessWidget {
  const PageTwo({super.key});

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
              ),
              OnboardingImage(path: AppImages.tracking),
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 40),
                child: RichText(
                  text: TextSpan(
                      text: "tracking".tr(),
                      style: GoogleFonts.playfairDisplay(
                          fontSize: 35,
                          color: Color(0xffAE709F),
                          fontWeight: FontWeight.w900),
                      children: [
                        TextSpan(
                          text: "tools".tr(),
                          style: GoogleFonts.playfairDisplay(
                              fontSize: 35,
                              color: Color(0XFF464646),
                              fontWeight: FontWeight.w900),
                        )
                      ]),
                ),
              ),
              Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 5),
                  child: Text(
                    "toolsDescription".tr(),
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.w400, fontSize: 15),
                  )),
              Padding(
                padding: const EdgeInsets.only(left: 40, right: 20, top: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.circle,
                          size: 8,
                          color: ThemeColors.primary,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "vitals".tr(),
                          style: GoogleFonts.inter(
                              color: ThemeColors.primary,
                              fontWeight: FontWeight.w400,
                              fontSize: 15),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.circle,
                          size: 8,
                          color: ThemeColors.primary,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "contractionTiming".tr(),
                          style: GoogleFonts.inter(
                              color: ThemeColors.primary,
                              fontWeight: FontWeight.w400,
                              fontSize: 15),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.circle,
                          size: 8,
                          color: ThemeColors.primary,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "kickCounts".tr(),
                          style: GoogleFonts.inter(
                              color: ThemeColors.primary,
                              fontWeight: FontWeight.w400,
                              fontSize: 15),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        Flexible(
            flex: 2,
            child: Image.asset(
              AppImages.pinkSide,
              fit: BoxFit.fill,
              height: double.infinity,
            ))
      ],
    );
  }
}
