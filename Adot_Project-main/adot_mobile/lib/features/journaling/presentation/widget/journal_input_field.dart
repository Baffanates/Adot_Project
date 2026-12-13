import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/colors.dart';
import 'package:flutter/material.dart';

class JournalTextInput extends StatefulWidget {
  JournalTextInput(
      {super.key,
      required this.headerText,
      required this.isRequired,
      required this.hintText,
      this.icon,
      this.isEditingMode,
      this.obscureText = false,
      this.isPasswordField = false,
      required this.textEditingController,
      required this.maxLines});
  String headerText;
  bool isRequired;
  String hintText;
  Widget? icon;
  bool obscureText;
  bool? isEditingMode;
  bool isPasswordField;
  TextEditingController textEditingController;
  int maxLines;

  @override
  State<JournalTextInput> createState() => _JournalTextInputState();
}

class _JournalTextInputState extends State<JournalTextInput> {
  bool visible = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 5,
        ),
        TextFormField(
          validator: (value) {
            if (widget.isRequired && value!.isEmpty) {
              return '${widget.headerText} should be provided';
            }
            return null;
          },
          inputFormatters: const [
            // LengthLimitingTextInputFormatter(widget.maxLines),
          ],
          enabled: widget.isEditingMode,
          controller: widget.textEditingController,
          obscureText: widget.obscureText,
          maxLines: widget.maxLines,
          // style: GoogleFonts.inter(fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.all(10.0), // Padding inside the text field
            hintText: widget.hintText,
            hintStyle: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.normal,
                fontSize: 16.0), // Placeholder text
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0), // Rounded corners
              borderSide: const BorderSide(
                  color: borderColor, width: 1.0), // Border color
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0), // Rounded corners
              borderSide: const BorderSide(
                  color: borderColor, width: 1.0), // Border color
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0), // Rounded corners
              borderSide: const BorderSide(
                  color: ThemeColors.lightPrimary,
                  width: 1.0), // Border color when focused
            ),
            filled: true,
            fillColor: Colors.white, // Background color
          ),
        ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
