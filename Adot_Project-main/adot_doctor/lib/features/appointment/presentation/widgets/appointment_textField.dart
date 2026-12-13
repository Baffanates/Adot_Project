import 'package:adot_doctor/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppointmentCustomTextField extends StatelessWidget {
  bool? isObscure;
  String? hintText;
  Icon? headingIcon;
  Function? onSubmitButton;
  FocusNode? focusNode_;
  TextInputType? textInputType;
  TextEditingController editingController;
  int? maxLine;

  AppointmentCustomTextField(
      {this.headingIcon,
      this.hintText,
      this.isObscure,
      this.onSubmitButton,
      this.focusNode_,
      this.textInputType,
      this.maxLine,
      required this.editingController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: TextField(
        controller: editingController,
        obscureText: isObscure ?? false,
        keyboardType: textInputType,
        focusNode: focusNode_,
        onSubmitted: (value) {
          onSubmitButton!();
        },
        
        maxLines: maxLine,
        decoration: InputDecoration(
          filled: true,
          fillColor: ThemeColors.lightGrey,
          hintText: hintText,
          prefixIcon: headingIcon,
          prefixIconColor: Colors.grey,
          hintStyle: GoogleFonts.inter(color: Colors.grey),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(10),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
