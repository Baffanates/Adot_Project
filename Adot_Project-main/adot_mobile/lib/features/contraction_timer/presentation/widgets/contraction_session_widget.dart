import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_session_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ContractionSessionWidget extends StatelessWidget {
  final int index;
  final ContractionSessionEntity contractionSessionEntity;

  ContractionSessionWidget(
      {required this.index, super.key, required this.contractionSessionEntity});

  @override
  Widget build(BuildContext context) {
    DateTime duration = DateTime(2024, 2, 20, 12, 0, 0);

    return Container(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: const Color(0xFFF1ECF0)),
        padding: const EdgeInsets.only(left: 30, right: 0, top: 10, bottom: 10),
        child: ExpansionTile(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          trailing: const SizedBox(
            width: 0,
          ),
          tilePadding: EdgeInsets.zero,
          title: Text(
            "${"contractions".tr()} $index",
            style: const TextStyle(
                color: ThemeColors.primary, fontWeight: FontWeight.bold),
          ),
          subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                customColumn(
                    context,
                    "${'avg'.tr()}  ${'duration'.tr().toLowerCase()}",
                    DateFormat.ms().format(duration.add(Duration(
                        milliseconds:
                            contractionSessionEntity.averageDuration))),
                    ThemeColors.primary,
                    ThemeColors.contractionLastBackground,
                    400,
                    200,
                    Alignment.centerLeft),
                Text(
                  DateFormat.yMMMMd()
                      .format(contractionSessionEntity.startTime),
                  style: const TextStyle(fontSize: 10),
                ),
                customColumn(
                    context,
                    "${'avg'.tr()}  ${'frequency'.tr().toLowerCase()}",
                    "${contractionSessionEntity.averageFrequency} / ${"min".tr()}",
                    const Color(0xFF38AE59),
                    const Color(0xFFD0E0D5),
                    400,
                    200,
                    Alignment.centerRight)
              ]),
          children: [
            ...List.generate(
              contractionSessionEntity.contractions.length,
              (index) => Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: ThemeColors.contractionLastBackground),
                margin: const EdgeInsets.only(
                    left: 10, right: 40, top: 10, bottom: 10),
                padding: const EdgeInsets.only(
                    left: 20, right: 20, top: 16, bottom: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ListingForChildren(
                        "startTime".tr(),
                        DateFormat("hh:mm:ss a").format(contractionSessionEntity
                            .contractions[index].startTime)),
                    ListingForChildren(
                        'endTime'.tr(),
                        DateFormat("hh:mm:ss a").format(contractionSessionEntity
                            .contractions[index].endTime)),
                    ListingForChildren(
                        'duration'.tr(),
                        DateFormat.ms().format(duration.add(
                            contractionSessionEntity.contractions[index].endTime
                                .difference(contractionSessionEntity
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
      Color secondaryColor,
      int fullLength,
      int averageDuration,
      Alignment crossAxisAlignment) {
    double percentage = averageDuration / fullLength;
    double estimatedWidth = MediaQuery.of(context).size.width / 4;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(
        height: 10,
      ),
      Text(
        text,
        style: const TextStyle(),
      ),
      const SizedBox(
        height: 5,
      ),
      Text(
        value,
        style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
      ),
      const SizedBox(
        height: 10,
      ),
      Stack(
        alignment: crossAxisAlignment,
        children: [
          Container(
            width: estimatedWidth,
            height: 10,
            decoration: BoxDecoration(
                color: secondaryColor, borderRadius: BorderRadius.circular(10)),
          ),
          Container(
            width: estimatedWidth * percentage,
            height: 10,
            decoration: BoxDecoration(
                color: primaryColor, borderRadius: BorderRadius.circular(10)),
          )
        ],
      ),
    ]);
  }

  Widget ListingForChildren(String text, String value) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: ThemeColors.primary)),
        Text(
          text,
          style: const TextStyle(fontSize: 10),
        )
      ],
    );
  }
}
