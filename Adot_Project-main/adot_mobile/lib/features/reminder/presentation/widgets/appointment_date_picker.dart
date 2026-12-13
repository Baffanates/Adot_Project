import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppointmentDatePicker extends StatefulWidget {
  final List content;
  Function callback;
  int? selectedDay;
  AppointmentDatePicker(
      {required this.content,
      required this.callback,
      required this.selectedDay,
      super.key});

  @override
  State<AppointmentDatePicker> createState() => _AppointmentDatePickerState();
}

class _AppointmentDatePickerState extends State<AppointmentDatePicker> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return SizedBox(
      height: height * 0.14,
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: widget.content.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                widget.callback(index);
              },
              child: Container(
                width: width * 0.2,
                margin: const EdgeInsets.all(8),
                // padding: EdgeInsets.only(left: 20, right: 20),
                decoration: BoxDecoration(
                    border: Border.all(
                        color: ThemeColors.reminderDateColor.withOpacity(0.1)),
                    color: widget.selectedDay == index
                        ? ThemeColors.primary
                        : Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        '${index + 1}',
                        style: GoogleFonts.inter(
                            fontSize: 26,
                            color: widget.selectedDay == index
                                ? Colors.white
                                : ThemeColors.reminderDateColor),
                      ),
                      Text(widget.content[index].toString().toUpperCase(),
                          style: GoogleFonts.inter(
                              fontSize: 16,
                              color: widget.selectedDay == index
                                  ? Colors.white
                                  : ThemeColors.reminderDateColor))
                    ]),
              ),
            );
          }),
    );
  }
}
