import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:flutter/material.dart';

class AdditionalInfoDropdown extends StatelessWidget {
  String title;
  String dropdownValue;
  List<String> items;
  final Function onChanged;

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
        width: MediaQuery.of(context).size.width * .4,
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
              style: CustomTextStyle.bodyGray,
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
                  child: Text(items, style: CustomTextStyle.titleBlack3),
                );
              }).toList(),
              // After selecting the desired option, it will
              // change the button value to the selected value
              onChanged: (String? newValue) {
                setState(() {
                  dropdownValue = newValue!;
                  onChanged(newValue);
                });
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
