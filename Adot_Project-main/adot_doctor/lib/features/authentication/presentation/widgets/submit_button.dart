import 'package:adot_doctor/core/colors/colors.dart';
import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  var onpressed;
  Widget child;
  SubmitButton({required this.onpressed, required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onpressed,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          color: ThemeColors.primary,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(child: child),
      ),
    );
  }
}
