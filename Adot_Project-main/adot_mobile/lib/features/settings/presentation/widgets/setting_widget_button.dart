import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomSettingWidgetButton extends StatelessWidget {
  CustomSettingWidgetButton({
    super.key,
    required this.onTap,
    required this.text,
  });

  VoidCallback onTap;
  String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(25),
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: GoogleFonts.inter(fontSize: 16),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Color(0xffA3A3A3),
            )
          ],
        ),
      ),
    );
  }
}
