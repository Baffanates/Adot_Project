import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TopicProgressBar extends StatelessWidget {
  TopicProgressBar({super.key, required this.progress});

  int progress;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.only(
          left: width * 0.05, right: width * 0.05, bottom: width * 0.02),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: LinearProgressIndicator(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              backgroundColor: ThemeColors.primary.withOpacity(0.3),
              valueColor:
                  const AlwaysStoppedAnimation<Color>(ThemeColors.primary),
              value: progress / 100,
              minHeight: 10,
            ),
          ),
          const SizedBox(
            width: 5,
          ),
          Text(
            '$progress%',
            style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500),
          )
        ],
      ),
    );
  }
}
