import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/features/contraction_timer/domain/entities/contraction_session_entity.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ContractionSessionWidget extends StatefulWidget {
  final int index;
  final ContractionSessionEntity contractionSessionEntity;

  ContractionSessionWidget(
      {required this.index, super.key, required this.contractionSessionEntity});

  @override
  State<ContractionSessionWidget> createState() =>
      _ContractionSessionWidgetState();
}

class _ContractionSessionWidgetState extends State<ContractionSessionWidget> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    DateTime duration = DateTime(2024, 2, 20, 12, 0, 0);

    return Container(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: const Color(0xFFF9FAFB)),
        padding: const EdgeInsets.only(left: 20, right: 0, top: 10, bottom: 10),
        child: ExpansionTile(
          onExpansionChanged: (value) {
            setState(() {
              print(value);
              isExpanded = value;
            });
          },
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          tilePadding: EdgeInsets.zero,
          trailing: const SizedBox(
            width: 0,
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${"Contraction"} ${widget.index}",
                style: const TextStyle(
                    color: Color(0xFF374151),
                    fontWeight: FontWeight.w500,
                    fontSize: 16),
              ),
              Icon(
                isExpanded
                    ? Icons.keyboard_arrow_right
                    : Icons.keyboard_arrow_down,
                size: 30,
                color: const Color(0xFF9CA3AF),
              )
            ],
          ),
          subtitle: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: ThemeColors.lightPrimary,
                  ),
                  child: Image.asset(AppImages.contraction)),
              const SizedBox(
                width: 5,
              ),
              customColumn(
                  context,
                  'Avg Duration',
                  DateFormat.ms().format(duration.add(Duration(
                      milliseconds:
                          widget.contractionSessionEntity.averageDuration))),
                  Colors.black,
                  400,
                  200,
                  Alignment.centerLeft),
              const SizedBox(
                width: 5,
              ),
              customColumn(
                  context,
                  "Avg Freq",
                  widget.contractionSessionEntity.averageFrequency
                      .toInt()
                      .toString(),
                  Colors.black,
                  400,
                  200,
                  Alignment.centerRight),
              const SizedBox(
                width: 5,
              ),
              customColumn(
                  context,
                  "Date",
                  DateFormat.yMMMd()
                      .format(widget.contractionSessionEntity.startTime),
                  Colors.black,
                  400,
                  200,
                  Alignment.centerRight)
            ],
          ),
          children: [
            ...List.generate(
              widget.contractionSessionEntity.contractions.length,
              (index) => Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.transparent),
                margin: const EdgeInsets.only(
                    left: 10, right: 40, top: 5, bottom: 5),
                padding: const EdgeInsets.only(
                    left: 20, right: 20, top: 5, bottom: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ListingForChildren(
                        "Start Time",
                        DateFormat("hh:mm:ss a").format(widget
                            .contractionSessionEntity
                            .contractions[index]
                            .startTime)),
                    ListingForChildren(
                        'End Time',
                        DateFormat("hh:mm:ss a").format(widget
                            .contractionSessionEntity
                            .contractions[index]
                            .endTime)),
                    ListingForChildren(
                        'Duration',
                        DateFormat.ms().format(duration.add(widget
                            .contractionSessionEntity
                            .contractions[index]
                            .endTime
                            .difference(widget.contractionSessionEntity
                                .contractions[index].startTime)))),
                  ],
                ),
              ),
            ),
          ],
        ));
  }

  Widget customColumn(
      BuildContext context,
      String text,
      String value,
      Color primaryColor,
      int fullLength,
      int averageDuration,
      Alignment crossAxisAlignment) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(
        height: 10,
      ),
      Text(
        text,
        style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF9CA3AF)),
      ),
      const SizedBox(
        height: 5,
      ),
      Text(
        value,
        style: GoogleFonts.inter(
          fontSize: 13,
          color: const Color(0xFF6B7280),
          fontWeight: FontWeight.w500,
        ),
      ),
      const SizedBox(
        height: 10,
      ),
    ]);
  }

  Widget ListingForChildren(String text, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style:
              GoogleFonts.inter(fontSize: 13, color: const Color(0xFF9CA3AF)),
        ),
        const SizedBox(
          height: 5,
        ),
        Text(value,
            style: GoogleFonts.inter(
                fontWeight: FontWeight.w500,
                fontSize: 13,
                color: const Color(0xFF6B7280))),
      ],
    );
  }
}
