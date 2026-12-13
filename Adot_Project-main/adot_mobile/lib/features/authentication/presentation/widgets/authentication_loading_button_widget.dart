import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';

class CustomLoadingButtonWidget extends StatefulWidget {
  CustomLoadingButtonWidget({
    super.key,
  });

  @override
  State<CustomLoadingButtonWidget> createState() =>
      _CustomLoadingButtonWidgetState();
}

class _CustomLoadingButtonWidgetState extends State<CustomLoadingButtonWidget> {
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
