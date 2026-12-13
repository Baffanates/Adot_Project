import 'package:adot_mobile/core/colors/colors.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DatePickerWidget extends StatefulWidget {
  DatePickerWidget(
      {super.key,
      required this.dueDate,
      required this.changeDueDate,
      required this.header});
  DateTime? dueDate;
  Function changeDueDate;
  Widget header;

  @override
  State<DatePickerWidget> createState() => _DatePickerWidgetState();
}

class _DatePickerWidgetState extends State<DatePickerWidget> {
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: widget.dueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != widget.dueDate) {
      widget.changeDueDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        widget.header,
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey,
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: TextButton(
            onPressed: () => _selectDate(context),
            child: Text(
              "${widget.dueDate?.month ?? "---"} | "
              "${widget.dueDate?.day ?? "---"} | "
              "${widget.dueDate?.year ?? "---"}",
              style:
                  GoogleFonts.inter(fontSize: 20, color: ThemeColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}
