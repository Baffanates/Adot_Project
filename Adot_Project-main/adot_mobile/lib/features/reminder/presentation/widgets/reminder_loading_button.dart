import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';

class ReminderLoadingButton extends StatefulWidget {
  ReminderLoadingButton({
    super.key,
  });

  @override
  State<ReminderLoadingButton> createState() =>
      _ReminderLoadingButtonState();
}

class _ReminderLoadingButtonState extends State<ReminderLoadingButton> {
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: null,
      style: ButtonStyle(
        // padding: EdgeInsets.all(5),
        backgroundColor: MaterialStateProperty.all<Color>(ThemeColors.primary),
        minimumSize: MaterialStateProperty.all<Size>(
          const Size(double.infinity, 50.0), // Width and height of the button
        ),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(10.0), // Adjust the radius as needed
          ),
        ),
      ),
      child: const CircularProgressIndicator(
        color: Colors.white,
      ),
    );
  }
}
