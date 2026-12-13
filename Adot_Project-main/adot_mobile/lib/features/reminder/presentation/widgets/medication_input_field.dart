import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MedicationInputField extends StatefulWidget {
  String name;
  String hintText;
  TextEditingController controller;
  MedicationInputField(
      {required this.name, required this.hintText, required this.controller});

  @override
  State<MedicationInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<MedicationInputField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.name,
              style:
                  GoogleFonts.inter(fontWeight: FontWeight.w500, fontSize: 16)),
          const SizedBox(
            height: 12,
          ),
          TextFormField(
            controller: widget.controller,
            cursorColor: ThemeColors.primary,
            decoration: InputDecoration(
              hintText: widget.hintText,
              errorMaxLines: 3,
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: ThemeColors.lightPrimary),
                borderRadius: BorderRadius.all(Radius.circular(10.0)),
              ),
              hintStyle:
                  GoogleFonts.inter(fontWeight: FontWeight.w400, fontSize: 14),
              prefixIconColor: ThemeColors.prefixSuffixIconColor,
              suffixIconColor: ThemeColors.prefixSuffixIconColor,
              fillColor: Colors.white,
              focusColor: Colors.white,
              hoverColor: Colors.white,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10.0)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
