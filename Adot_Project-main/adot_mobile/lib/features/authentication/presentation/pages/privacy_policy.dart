import 'package:adot_mobile/core/colors/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacyPolicyWidget extends StatelessWidget {
  Widget bulletText(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '•',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              text,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('appBarTitle'.tr()),
        centerTitle: true,
        leading: IconButton(
            onPressed: () {
              context.pop();
            },
            icon: const Icon(Icons.arrow_back)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'introText'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'personalInfoTitle'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              bulletText('accountInfoText'.tr()),
              bulletText('pregnancyInfoText'.tr()),
              bulletText('deviceInfoText'.tr()),
              bulletText('usageDataText'.tr()),
              const SizedBox(height: 16),
              Text(
                'useInfoTitle'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              bulletText('provideServicesText'.tr()),
              bulletText('personalizedInfoText'.tr()),
              bulletText('communicateText'.tr()),
              bulletText('improveAppText'.tr()),
              bulletText('protectUsersText'.tr()),
              const SizedBox(height: 16),
              Text(
                'shareInfoTitle'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'shareInfoText'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              bulletText('requiredByLawText'.tr()),
              bulletText('protectRightsText'.tr()),
              bulletText('preventFraudText'.tr()),
              const SizedBox(height: 16),
              Text(
                'protectInfoTitle'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'protectInfoText'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'yourChoicesTitle'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'choicesIntroText'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              bulletText('notProvideInfoText'.tr()),
              bulletText('optOutText'.tr()),
              bulletText('requestAccessText'.tr()),
              const SizedBox(height: 16),
              Text(
                'changesTitle'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'changesText'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'contactTitle'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text.rich(
                TextSpan(
                    text: 'contactIntroText'.tr(),
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(
                        text: 'contact-adot@a2sv.org',
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: ThemeColors.primary),
                      )
                    ]),
              ),
              const Center(
                child: Text(
                  "Adot",
                  style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 60,
                      color: Color(0x45124A1F),
                      fontFamily: 'Miama'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
