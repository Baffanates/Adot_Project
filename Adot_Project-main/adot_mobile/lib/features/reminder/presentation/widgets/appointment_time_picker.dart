import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AppointmentTimePicker extends StatefulWidget {
  AppointmentTimePicker({
    super.key,
    required this.header,
    required this.date,
    required this.onChange,
  });

  Widget header;

  VoidCallback onChange;
  DateTime? date;

  @override
  State<AppointmentTimePicker> createState() => _AppointmentTimePickerState();
}

class _AppointmentTimePickerState extends State<AppointmentTimePicker> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.header,
        const SizedBox(
          height: 5,
        ),
        GestureDetector(
          onTap: () => widget.onChange(),
          child: Container(
              // height: 20,
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey, // Set the border color to grey
                ),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Text(
                widget.date != null
                    ? DateFormat('hh:mm a').format(widget.date!)
                    : '---',
                style: GoogleFonts.inter(),
              )),
        ),
      ],
    );
  }
}
