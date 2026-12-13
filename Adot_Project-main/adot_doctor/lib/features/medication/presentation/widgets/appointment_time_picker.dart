import 'package:adot_doctor/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppointmentTimePicker extends StatefulWidget {
   AppointmentTimePicker({
    super.key,
    required this.header,
    required this.date,
    required this.onChange,
  });

  Widget header;

  VoidCallback onChange;
  String date;

  @override
  State<AppointmentTimePicker> createState() => _AppointmentTimePickerState();
}

class _AppointmentTimePickerState extends State<AppointmentTimePicker> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 5, left: 16, right: 16, top: 8),
      decoration: BoxDecoration(
        color: ThemeColors.lightGrey,
        borderRadius: BorderRadius.circular(8),
        // border: Border.all(color: Colors.black),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widget.header,
          const SizedBox(
            height: 10,
          ),
          GestureDetector(
            onTap: () => widget.onChange(),
            child: Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Text(
                  widget.date,
                  style: GoogleFonts.inter(),
                )),
          ),
        ],
      ),
    );
  }
}
