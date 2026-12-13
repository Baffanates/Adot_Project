import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:flutter/material.dart';

class InfoColumnWidget extends StatelessWidget {
  final String title;
  final String value;
  const InfoColumnWidget({required this.title, required this.value, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: CustomTextStyle.bodyGray,
        ),
        Text(
          value,
          style: CustomTextStyle.titleBlack3,
        )
      ],
    );
  }
}
