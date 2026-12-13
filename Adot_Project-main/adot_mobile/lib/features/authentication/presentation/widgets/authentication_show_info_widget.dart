import 'package:adot_mobile/core/colors/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShowInfoDialog extends StatelessWidget {
  ShowInfoDialog({
    super.key,
    required this.infoText,
    required this.headerText,
  });
  String infoText;
  String headerText;

  // Function to show the info dialog
  void _showInfoDialog(context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("info".tr()),
          content:
              Text(infoText, style: GoogleFonts.inter(color: Colors.black)),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text("close".tr()),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          headerText,
          style: GoogleFonts.inter(
              fontWeight: FontWeight.w400, color: ThemeColors.inputLabelColor),
        ),
        IconButton(
          onPressed: () => _showInfoDialog(
              context), // Call the function when the icon is pressed
          icon: const Icon(
            Icons.info_outline,
          ),
        ),
      ],
    );
  }
}
