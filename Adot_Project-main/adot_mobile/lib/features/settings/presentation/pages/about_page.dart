import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text('aboutAdotTitle'.tr()),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'description'.tr(),
              style: GoogleFonts.inter(fontSize: 16),
            ),
            SizedBox(height: 16.0),
            Text(
              'features_intro'.tr(),
              style: GoogleFonts.inter(fontSize: 16),
            ),
            SizedBox(height: 8.0),
            BulletPoint("track_pregnancy".tr()),
            BulletPoint("log_symptoms".tr()),
            BulletPoint("get_tips_advice".tr()),
            BulletPoint("connect_community".tr()),
            SizedBox(height: 16.0),
            Text(
              "features_section".tr(),
              style: GoogleFonts.inter(fontSize: 16),
            ),
            BulletPoint("pregnancy_tracker".tr()),
            BulletPoint(
              "expert_advice".tr(),
            ),
            BulletPoint("supportive_community".tr()),
            SizedBox(height: 16.0),
            Text(
              "benefits_section".tr(),
              style: GoogleFonts.inter(fontSize: 16),
            ),
            BulletPoint("stay_informed".tr()),
            BulletPoint("empower_yourself".tr()),
            BulletPoint("connect_others".tr()),
            SizedBox(height: 16.0),
            Text(
              'unique_features_section'.tr(),
              style: GoogleFonts.inter(fontSize: 16),
            ),
            BulletPoint("personalized_tracker".tr()),
            BulletPoint("expert_advice_2".tr()),
            BulletPoint("supportive_community_2".tr()),
            BulletPoint("privacy_commitment".tr()),
            SizedBox(height: 16.0),
            Text(
              'how_to_use_section'.tr(),
              style: GoogleFonts.inter(fontSize: 16),
            ),
            BulletPoint('download_app'.tr()),
            BulletPoint('track_pregnancy_2'.tr()),
            SizedBox(height: 16.0),
            Text(
              'privacy_policy_section'.tr(),
              style: GoogleFonts.inter(fontSize: 16),
            ),
            BulletPoint('privacy_commitment_2'.tr()),
            SizedBox(height: 16.0),
            Text(
              'contact_section'.tr(),
              style: GoogleFonts.inter(fontSize: 16),
            ),
            BulletPoint('contact_info'.tr()),
            SizedBox(height: 16.0),
            Text(
              'health_impact_section'.tr(),
              style: GoogleFonts.inter(fontSize: 16),
            ),
            BulletPoint('health_commitment'.tr()),
            BulletPoint('impact_ways'.tr()),
            BulletPoint('stay_informed_2'.tr()),
            BulletPoint('identify_problems'.tr()),
            BulletPoint('connect_women'.tr()),
            BulletPoint('development_section'.tr()),
            SizedBox(height: 16.0),
            BulletPoint('comprehensive_tracker'.tr()),
            BulletPoint('personalized_mood_tracker'.tr()),
            BulletPoint('integrated_community'.tr()),
            BulletPoint('health_experts'.tr()),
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
    );
  }
}

class BulletPoint extends StatelessWidget {
  final String text;

  BulletPoint(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '•',
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(width: 8.0),
        Expanded(
            child: Text(
          text,
          style: GoogleFonts.inter(fontSize: 16),
        )),
      ],
    );
  }
}
