import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/onboarding/presentation/widgets/onboarding_image.dart';
import 'package:adot_mobile/features/onboarding/presentation/widgets/page_three.dart';
import 'package:adot_mobile/features/onboarding/presentation/widgets/page_two.dart';
import 'package:adot_mobile/features/onboarding/presentation/widgets/top_part.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dots_indicator/dots_indicator.dart';

enum Language { english, amharic }

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with SingleTickerProviderStateMixin {
  String selectedLanguage = UserSimplePrefernce.getLanguage();
  int pagePosition = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.backgroundColor,
      body: Stack(alignment: Alignment.topCenter, children: [
        Positioned(
          bottom: 50,
          child: DotsIndicator(
            dotsCount: 3,
            position: pagePosition,
            decorator: DotsDecorator(
              activeColor: const Color(
                0xff975BB2,
              ),
            ),
          ),
        ),
        PageView(
          onPageChanged: (value) {
            setState(() {
              pagePosition = value;
            });
          },
          children: [
            pageOne(),
            PageTwo(),
            PageThree(),
          ],
        )
      ]),
    );
  }

  Widget pageOne() {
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
                OnboardingImage(path: AppImages.welcome),
                Padding(
                  padding: const EdgeInsets.only(left: 20, top: 40),
                  child: Text(
                    "welcome_title".tr(),
                    style: GoogleFonts.playfairDisplay(
                        fontSize: 35,
                        color: Color(0xff975BB2),
                        fontWeight: FontWeight.w900),
                  ),
                ),
                Padding(
                    padding: EdgeInsets.only(left: 20, right: 20, top: 5),
                    child: Text(
                      "welcome_message".tr(),
                      style: GoogleFonts.inter(fontSize: 15),
                    )
                    // RichText(
                    //   text: TextSpan(
                    //       text: 'Welcome to ',
                    //       style: GoogleFonts.inter(
                    //           color: Colors.black, fontSize: 15),
                    //       children: [
                    //         TextSpan(
                    //           text: 'Adot, ',
                    //           style: GoogleFonts.inter(
                    //             color: Color(0xff8C50D8),
                    //             fontSize: 15,
                    //           ),
                    //         ),
                    //         TextSpan(
                    //           text:
                    //               'your trusted partner for a safe and healthy pregnancy journey.',
                    //           style: GoogleFonts.inter(
                    //               color: Colors.black, fontSize: 15),
                    //         )
                    //       ]),
                    // ),
                    ),
                Padding(
                  padding: EdgeInsets.only(left: 20, right: 20, top: 10),
                  child: Row(children: [
                    Image.asset(AppImages.languageTr),
                    Expanded(
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              'English',
                              style: GoogleFonts.inter(),
                            ),
                            leading: Radio(
                              activeColor: Color(0XFF975BB2),
                              groupValue: selectedLanguage,
                              value: 'English',
                              onChanged: (value) {
                                setState(() {
                                  selectedLanguage = value ?? 'English';
                                  UserSimplePrefernce.setLanguage('English');
                                  context.setLocale(Locale('en', 'US'));
                                });
                              },
                            ),
                          ),
                          ListTile(
                            title: Text(
                              'አማርኛ',
                              style: GoogleFonts.inter(),
                            ),
                            leading: Radio(
                              activeColor: Color(0XFF975BB2),
                              groupValue: selectedLanguage,
                              value: 'Amharic',
                              onChanged: (value) {
                                setState(() {
                                  selectedLanguage = value ?? 'Amharic';
                                  UserSimplePrefernce.setLanguage('Amharic');
                                  context.setLocale(Locale('am', 'ET'));
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    )
                  ]),
                ),
              ],
            )),
        Flexible(
            flex: 2,
            child: Image.asset(
              AppImages.purpleSide,
              fit: BoxFit.fill,
              height: double.infinity,
            ))
      ],
    );
  }
}
