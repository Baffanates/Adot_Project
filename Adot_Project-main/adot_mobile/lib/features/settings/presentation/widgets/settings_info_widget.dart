import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingInfo extends StatelessWidget {
  SettingInfo({
    super.key,
    required this.infoText,
    required this.leadingText,
    this.isEnabled = false,
    this.textInputType,
    this.controller,
    required this.validation,
  });
  String leadingText;
  String infoText;
  bool isEnabled;
  TextInputType? textInputType;
  TextEditingController? controller;
  Function validation;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 1,
          child: Text(
            leadingText,
            style: GoogleFonts.inter(color: Colors.black, fontSize: 17),
          ),
        ),
        Expanded(
          child: TextFormField(
            validator: (e) => validation(e),
            controller: controller,
            keyboardType: textInputType,
            textAlign: TextAlign.right,
            enabled: isEnabled,
            style: GoogleFonts.inter(
              color: Colors.grey,
              fontSize: 18,
            ),
            decoration: const InputDecoration(
              errorMaxLines: 3,
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(0),
            ),
          ),
        )
      ],
    );
  }
}
