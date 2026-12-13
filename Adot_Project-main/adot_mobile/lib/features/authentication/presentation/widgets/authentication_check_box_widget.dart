import 'package:adot_mobile/core/colors/colors.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomCheckBox extends StatefulWidget {
  CustomCheckBox({
    Key? key, // Fix the key parameter here
    required this.choice,
    required this.header,
    required this.onChanged,
  }) : super(key: key);

  bool? choice;
  Widget header;
  Function onChanged;

  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.header,
        Row(
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Radio(
                  activeColor: ThemeColors.primary,
                  value: true,
                  fillColor: MaterialStateColor.resolveWith(
                      (states) => ThemeColors.primary),
                  groupValue: widget.choice,
                  onChanged: (value) => widget.onChanged(value),
                ),
                Text("yes".tr()),
              ],
            ),
            const SizedBox(
              width: 20,
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Radio(
                  value: false,
                  fillColor: MaterialStateColor.resolveWith(
                      (states) => ThemeColors.primary),
                  activeColor: ThemeColors.primary,
                  groupValue: widget.choice,
                  onChanged: (value) => widget.onChanged(value),
                ),
                Text("no".tr()),
              ],
            ),
          ],
        )
      ],
    );
  }
}
