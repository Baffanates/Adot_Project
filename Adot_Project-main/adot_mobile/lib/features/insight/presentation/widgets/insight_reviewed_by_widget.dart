import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReviewedByWidget extends StatelessWidget {
  ReviewedByWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: <Widget>[
          Container(
            height: 24,
            width: 24,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.red,
            ),
            child: Center(
              child: Text(
                "B",
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 11,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Reviewed By',
                  style: GoogleFonts.inter(fontSize: 12, color: Colors.grey),
                ),
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.inter(fontSize: 12, color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                        text: 'blueHealth'.tr(),
                        style: GoogleFonts.inter(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
