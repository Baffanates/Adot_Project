import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AccountSettingsButton extends StatelessWidget {
  AccountSettingsButton({
    super.key,
    required this.onTap,
    required this.icon,
    required this.text,
  });
  VoidCallback onTap;
  IconData icon;
  String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          const SizedBox(
            width: 10,
          ),
          Text(
            text,
            style: GoogleFonts.inter(color: Colors.black, fontSize: 18),
          )
        ],
      ),
    );
  }
}
