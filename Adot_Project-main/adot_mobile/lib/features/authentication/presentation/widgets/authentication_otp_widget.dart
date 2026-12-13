import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpWidget extends StatefulWidget {
  OtpWidget({
    super.key,
    required this.otpControllers,
  });

  List<TextEditingController> otpControllers;

  @override
  State<OtpWidget> createState() => _OtpWidgetState();
}

class _OtpWidgetState extends State<OtpWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(
        6,
        (index) => SizedBox(
          width: 40.0, // Adjust the width of each input field
          child: TextField(
            controller: widget.otpControllers[index],
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly
            ], // Allow only digits
            maxLength: 1,
            cursorColor: ThemeColors.primary,
            decoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: const BorderSide(
                    color: ThemeColors.primary,
                  )),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: const BorderSide(
                    color: Color(0xffCDCED1),
                  )),
              counter: const Offstage(), // Hide character counter
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            onChanged: (value) {
              // Automatically move to the next input field when a character is entered
              if (value.isNotEmpty && index < 5) {
                FocusScope.of(context).nextFocus();
              }
            },
          ),
        ),
      ),
    );
  }
}
