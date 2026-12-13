import 'package:adot_mobile/core/colors/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        title: Text('termsAndConditions'.tr()),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'termsAndConditionsDetail'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 24.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'agreementToTerms'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'agreementToTermsDescription'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'licenseToUseApp'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'licenseToUseAppDescription'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'dataPrivacyAndSecurity'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'dataPrivacyAndSecurityDescription'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'healthInformation'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'healthInformationDescription'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'intellectualPropertyRights'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'intellectualPropertyRightsDescription'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'disputeResolution'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'disputeResolutionDescription'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'changesToTerms'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'changesToTermsDescription'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'termination'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'terminationDescription'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'contactUs'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text.rich(
                TextSpan(
                    style: GoogleFonts.inter(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w400,
                    ),
                    text: 'contactUsDescription'.tr(),
                    children: [
                      TextSpan(
                        text: 'contact-adot@a2sv.org.',
                        style: GoogleFonts.inter(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w400,
                          color: ThemeColors.primary,
                        ),
                      )
                    ]),
              ),
              const SizedBox(height: 16.0),
              Text(
                'acknowledgment'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'acknowledgmentDescription'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'lastUpdatedText'.tr(),
                style: GoogleFonts.inter(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16.0),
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
