import 'package:adot_doctor/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReminderDropDown extends StatefulWidget {
  ReminderDropDown({
    super.key,
    required this.header,
    required this.items,
    required this.dropdownValue,
    required this.onChange,
  });

  Widget header;

  Function onChange;
  List<String> items;
  String? dropdownValue;

  @override
  State<ReminderDropDown> createState() => _DropDownWidgetState();
}

class _DropDownWidgetState extends State<ReminderDropDown> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widget.header,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.grey, // Set the border color to grey
              ),
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton(
                
                style: GoogleFonts.inter(
                    color: ThemeColors.loginInputColor, fontSize: 14),
                hint: widget.header,
                isExpanded: true, // Make the dropdown span the container
                value: widget.dropdownValue,
                icon: const Icon(Icons.keyboard_arrow_down),
                items: widget.items.map((String items) {
                  return DropdownMenuItem(
                    value: items,
                    child: Text(
                      items,
                      style: GoogleFonts.inter(fontWeight: FontWeight.normal),
                    ),
                  );
                }).toList(),
                // After selecting the desired option, it will
                // change the button value to the selected value
                onChanged: (String? value) => widget.onChange(value),
                focusColor: Colors.white,
                // Set focusColor to transparent
              ),
            ),
          ),
        ],
      ),
    );
  }
}
