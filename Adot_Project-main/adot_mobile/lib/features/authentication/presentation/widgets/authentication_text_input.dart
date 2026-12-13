import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextInput extends StatefulWidget {
  CustomTextInput(
      {super.key,
      required this.headerText,
      required this.isRequired,
      required this.hintText,
      this.icon,
      this.obscureText = false,
      this.isPasswordField = false,
      required this.textEditingController,
      this.maxLength = 50,
      this.keyboardType,
      required this.validation});
  String headerText;
  bool isRequired;
  String hintText;
  Widget? icon;
  bool obscureText;
  bool isPasswordField;
  TextEditingController textEditingController;
  int maxLength;
  TextInputType? keyboardType;
  Function validation;

  @override
  State<CustomTextInput> createState() => _CustomTextInputState();
}

class _CustomTextInputState extends State<CustomTextInput> {
  bool visible = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
                text: widget.headerText,
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: ThemeColors.inputLabelColor,
                ),
                children: [
                  widget.isRequired
                      ? TextSpan(
                          text: ' *',
                          style: GoogleFonts.inter(
                            color: Colors.red,
                          ))
                      : const TextSpan()
                ]),
          ),
          const SizedBox(
            height: 15,
          ),
          TextFormField(
              keyboardType: widget.keyboardType,
              validator: (value) => widget.validation(value),
              inputFormatters: [
                LengthLimitingTextInputFormatter(widget.maxLength),
              ],
              controller: widget.textEditingController,
              obscureText: widget.obscureText,
              cursorColor: ThemeColors.primary,
              decoration: InputDecoration(
                errorMaxLines: 3,
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: ThemeColors.lightPrimary),
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
                hintStyle: GoogleFonts.inter(
                    fontWeight: FontWeight.w400, fontSize: 14),
                prefixIconColor: ThemeColors.prefixSuffixIconColor,
                suffixIconColor: ThemeColors.prefixSuffixIconColor,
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
                prefixIcon: widget.icon,
                hintText: widget.hintText,
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
              )),
          const SizedBox(
            height: 10,
          )
        ],
      ),
    );
  }
}
