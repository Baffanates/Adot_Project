import 'package:adot_doctor/core/colors/colors.dart';
import 'package:flutter/material.dart';

import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:adot_doctor/core/constants/custom_text_style.dart';

class CustomPhoneNumberWidget extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final bool isMandatory;

  const CustomPhoneNumberWidget(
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
          IntlPhoneField(
            flagsButtonPadding:
                const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            pickerDialogStyle:
                PickerDialogStyle(countryNameStyle: GoogleFonts.inter()),
            style: GoogleFonts.inter(
              fontWeight: FontWeight.normal,
            ),
            dropdownTextStyle: GoogleFonts.inter(fontWeight: FontWeight.normal),
            decoration: InputDecoration(
                hintText: "",
                hintStyle: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                ),
                contentPadding: EdgeInsets.zero,
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(10),
                ),
                errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.transparent),
                    borderRadius: BorderRadius.circular(10)),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.transparent),
                    borderRadius: BorderRadius.circular(10))),
            initialCountryCode: 'ET',
            onChanged: (phone) async {
              try {
                bool isValidNumber = phone.isValidNumber();
                if (isValidNumber) {
                  controller.text = phone.completeNumber;
                }
              } catch (e) {
                controller.text = "";
              }
            },
          ),
        ],
      ),
    );
  }
}
