import 'dart:ui';

import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/utils/format_trimester_superscript.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WeekSelection extends StatefulWidget {
  WeekSelection({
    Key? key, // Fix the key parameter here
    required this.selectedWeek,
    required this.onTap,
    required this.header,
  }) : super(key: key);

  int? selectedWeek;
  Function onTap;
  Widget header;

  @override
  State<WeekSelection> createState() => _WeekSelectionState();
}

class _WeekSelectionState extends State<WeekSelection> {
  // Initially select the 2nd week

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        widget.header,
        SingleChildScrollView(
          scrollDirection: Axis.horizontal, // Enable horizontal scrolling
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(12, (index) {
              final week = index + 1; // Week number from 1 to 40
              return GestureDetector(
                onTap: () => widget.onTap(week),
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
                  width: 50.0,
                  height: 50.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.selectedWeek != null &&
                            widget.selectedWeek == week
                        ? ThemeColors.primary // Selected week color
                        : Colors.white, // Unselected week color
                    border: Border.all(
                      color: ThemeColors.primary, // Border color
                      width: 1.0, // Border width
                    ),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "$week",
                          style: GoogleFonts.inter(
                            color: widget.selectedWeek != null &&
                                    widget.selectedWeek == week
                                ? Colors.white // Selected week color
                                : ThemeColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          formatTrimesterSuperScript(week),
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            // fontWeight: FontWeight.bold,
                            color: widget.selectedWeek != null &&
                                    widget.selectedWeek == week
                                ? Colors.white // Selected week color
                                : ThemeColors.primary,
                            fontFeatures: const [FontFeature.superscripts()],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
