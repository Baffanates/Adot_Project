import 'package:adot_doctor/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthenticationTextField extends StatefulWidget {
  AuthenticationTextField({
    super.key,
    required this.hintText,
    this.icon,
    this.obscureText = false,
    this.isPasswordField = false,
    required this.textEditingController,
    this.maxLength = 50,
    this.keyboardType,
    required this.validation,
  });
  String hintText;
  Widget? icon;
  bool obscureText;
  bool isPasswordField;
  TextEditingController textEditingController;
  int maxLength;
  TextInputType? keyboardType;
  Function validation;

  @override
  State<AuthenticationTextField> createState() =>
      _AuthenticationTextFieldState();
}

class _AuthenticationTextFieldState extends State<AuthenticationTextField> {
  bool visible = false;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
        keyboardType: widget.keyboardType,
        validator: (value) => widget.validation(value),
        inputFormatters: [
          LengthLimitingTextInputFormatter(widget.maxLength),
        ],
        controller: widget.textEditingController,
        obscureText: widget.obscureText,
        cursorColor: ThemeColors.primary,
        style: GoogleFonts.inter(
            color: ThemeColors.loginInputColor, fontSize: 14),
        decoration: InputDecoration(
          filled: true,
          fillColor: ThemeColors.lightGrey,
          errorMaxLines: 3,
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
          ),
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: ThemeColors.primary),
              borderRadius: BorderRadius.all(Radius.circular(10.0))),
          hintStyle:
              GoogleFonts.inter(fontWeight: FontWeight.w400, fontSize: 14),
          labelStyle: GoogleFonts.inter(
              color: ThemeColors.loginInputColor, fontSize: 14),
          suffixIconColor: ThemeColors.loginInputColor,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          suffixIcon: widget.isPasswordField == true
              ? IconButton(
                  icon: Icon(widget.obscureText
                      ? Icons.visibility
                      : Icons.visibility_off),
                  onPressed: () {
                    setState(() {
                      widget.obscureText = !widget.obscureText;
                    });
                  },
                )
              : null,
          labelText: widget.hintText,
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
          ),
        ));
  }
}
