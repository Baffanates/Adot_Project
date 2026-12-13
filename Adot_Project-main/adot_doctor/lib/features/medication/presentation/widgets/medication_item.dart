
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MedicationItem extends StatelessWidget {
  final String title;
  final String value;
  MedicationItem({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
              fontWeight: FontWeight.w400,
              fontSize: 13,
              color: const Color(0xFF9CA3AF)),
        ),
        Text(
          value,
          style: GoogleFonts.inter(
              fontWeight: FontWeight.w400,
              fontSize: 15,
              color: const Color(0xFF6B7280)),
        ),
      ],
    );
  }
}
