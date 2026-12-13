import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppointmentDropDown extends StatefulWidget {
  AppointmentDropDown({
    super.key,
    required this.header,
    required this.items,
    required this.dropdownValue,
    required this.onChange,
    required this.color,
    required this.fontSize
  });

  Widget header;

  Function onChange;
  List<String> items;
  String? dropdownValue;
  Color color;
  double fontSize;

  @override
  State<AppointmentDropDown> createState() => _AppointmentDropDownState();
}

class _AppointmentDropDownState extends State<AppointmentDropDown> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.header,
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(
              color: widget.color, // Set the border color to grey
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton(
              isExpanded: true, // Make the dropdown span the container
              value: widget.dropdownValue,
              icon: const Icon(Icons.keyboard_arrow_down),
              items: widget.items.map((String items) {
                return DropdownMenuItem(
                  value: items,
                  child: Text(
                    items,
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.normal, fontSize: widget.fontSize),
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
    );
  }
}
