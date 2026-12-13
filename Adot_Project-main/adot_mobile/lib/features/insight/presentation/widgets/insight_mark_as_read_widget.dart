import 'package:adot_mobile/core/colors/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MarkAsReadWidget extends StatelessWidget {
  const MarkAsReadWidget({super.key, required this.markAsRead});

  final VoidCallback markAsRead;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("readingFinished".tr(),
              style:
                  GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w300)),
          TextButton(
            onPressed: markAsRead,
            style: ButtonStyle(
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  const RoundedRectangleBorder(
                side: BorderSide(width: 1.5, color: ThemeColors.primary),
                borderRadius: BorderRadius.all(Radius.circular(10.0)),
              )),
            ),
            child: Text(
              "done".tr(),
              style: GoogleFonts.inter(
                  color: ThemeColors.primary, fontWeight: FontWeight.w400),
            ),
          ),
        ],
      ),
    );
  }
}
