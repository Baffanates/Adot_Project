import 'package:adot_mobile/core/colors/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomPhoneNumberWidget extends StatelessWidget {
  const CustomPhoneNumberWidget({
    super.key,
    required TextEditingController phoneNumberController,
  }) : _phoneNumberController = phoneNumberController;

  final TextEditingController _phoneNumberController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              "phoneNumberLabel".tr(),
              style: GoogleFonts.inter(fontSize: 15),
              textAlign: TextAlign.left,
            ),
          ],
        ),
        SizedBox(
          height: 15,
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
            hintText: "phoneNumberLabel".tr(),
            hintStyle: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.normal,
            ),
            contentPadding: EdgeInsets.zero,
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: ThemeColors.lightPrimary),
              borderRadius: BorderRadius.all(Radius.circular(10.0)),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          initialCountryCode: 'ET',
          onChanged: (phone) async {
            try {
              bool isValidNumber = phone.isValidNumber();
              if (isValidNumber) {
                _phoneNumberController.text = phone.completeNumber;
              }
            } catch (e) {
              _phoneNumberController.text = "";
            }
          },
        ),
      ],
    );
  }
}
