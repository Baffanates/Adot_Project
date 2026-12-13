import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:flutter/material.dart';

class PatientTextField extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final bool isMandatory;

  const PatientTextField(
      {required this.title,
      required this.controller,
      required this.isMandatory,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 16, bottom: 8, left: 16, right: 16),
      padding: EdgeInsets.only(left: 16, top: 8),
      decoration: BoxDecoration(
          color: ThemeColors.lightGrey,
          borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(
                title,
                style: CustomTextStyle.bodyGray,
              ),
              SizedBox(width: 8),
              Text(isMandatory ? '*' : '', style: TextStyle(color: Colors.red))
            ],
          ),
          TextField(
              controller: controller,
              style: CustomTextStyle.titleBlack2,
              scrollPadding: EdgeInsets.zero,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
                fillColor: Colors.grey[200],
              ))
        ],
      ),
    );
  }
}
