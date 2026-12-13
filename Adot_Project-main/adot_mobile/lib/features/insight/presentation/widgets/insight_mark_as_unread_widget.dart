import 'package:adot_mobile/core/colors/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MarkAsUnReadWidget extends StatelessWidget {
  const MarkAsUnReadWidget({super.key, required this.markAsRead});

  final VoidCallback markAsRead;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check,
                color: ThemeColors.primary,
              ),
              const SizedBox(
                width: 3,
              ),
              Text("readingFinished".tr(),
                  style: GoogleFonts.inter(
                      fontSize: 14, fontWeight: FontWeight.w300)),
            ],
          ),
          TextButton(
            onPressed: markAsRead,
            child: Text(
              "undo".tr(),
              style: GoogleFonts.inter(
                  color: ThemeColors.primary, fontWeight: FontWeight.w400),
            ),
          ),
        ],
      ),
    );
  }
}
