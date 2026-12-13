import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdditionalInfoDropdown extends StatelessWidget {
  String title;
  String dropdownValue;
  List<String> items;
  void Function(String?) onChanged;

  AdditionalInfoDropdown(
      {required this.title,
      required this.dropdownValue,
      required this.items,
      required this.onChanged,
      super.key});

  @override
  Widget build(BuildContext context) {
    // String dropdownValue = 'Select'; // Default value
    // List<String> items = ['Select', 'Yes', 'No'];
    return StatefulBuilder(builder: (context, setState) {
      return Container(
        padding: const EdgeInsets.only(bottom: 0, left: 16, right: 16, top: 8),
        decoration: BoxDecoration(
          color: ThemeColors.lightGrey,
          borderRadius: BorderRadius.circular(8),
          // border: Border.all(color: Colors.black),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(fontSize: 16, color: ThemeColors.grey),
            ),
            DropdownButton(
              padding: const EdgeInsets.all(0),
              elevation: 0,
              underline: Container(),
              isExpanded: true, // Make the dropdown span the container
              value: dropdownValue,
              icon: const Icon(Icons.keyboard_arrow_down),
              items: items.map((String items) {
                return DropdownMenuItem(
                  value: items,
                  child: Text(items,
                      style: GoogleFonts.inter(
                          fontSize: 16, fontWeight: FontWeight.normal)),
                );
              }).toList(),
              // After selecting the desired option, it will
              // change the button value to the selected value
              onChanged: (String? value) {
                onChanged(value);
              },
              focusColor: Colors.white,
              // Set focusColor to transparent
            ),
          ],
        ),
      );
    });
  }
}
