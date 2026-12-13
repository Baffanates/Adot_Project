import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class JournalModal extends StatelessWidget {
  const JournalModal({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: textColor,
      icon: Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 25,
            ),
          )),
      title: Text(
        'Enjoy the rest of your day !!!',
        style: GoogleFonts.inter(
            fontSize: 26, color: Colors.white, fontWeight: FontWeight.bold),
      ),
      content: Image.asset(
        AppImages.smileJournal,
        height: 80,
        width: 80,
      ),
    );
  }
}
