import 'package:adot_mobile/features/dashboard/presentation/widgets/tool.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:google_fonts/google_fonts.dart';

class ToolsSection extends StatelessWidget {
  const ToolsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 30, right: 30, bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              "toolsSectionTitle".tr(),
              style:
                  GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w600),
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Tool(
                image: 'assets/images/dashboard/measures.png',
                title: "measurementVitalsTitle".tr(),
                action: "measurementVitalsAction".tr(),
                url: RouteNames.vitalsPageRoute),
            Tool(
                image: 'assets/images/dashboard/journal.png',
                title: "journalTitle".tr(),
                action: "journalAction".tr(),
                url: RouteNames.journal)
          ]),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Tool(
                  image: 'assets/images/dashboard/kick.png',
                  title: "kickCounterTitle".tr(),
                  action: "kickCounterAction".tr(),
                  url: RouteNames.kickCounterRoute),
              Tool(
                  image: 'assets/images/dashboard/contraction.png',
                  title: "contractionTimerTitle".tr(),
                  action: "contractionTimerAction".tr(),
                  url: RouteNames.contractionTimerRoute)
            ],
          ),
        ],
      ),
    );
  }
}
