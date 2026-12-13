import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_session_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LastContractionWidget extends StatelessWidget {
  final ContractionSessionEntity contractionSessionEntity;
  final int totalContractions;
  const LastContractionWidget({
    super.key,
    required this.contractionSessionEntity,
    required this.totalContractions,
  });

  @override
  Widget build(BuildContext context) {
    DateTime duration = DateTime(2024, 2, 20, 12, 0, 0);
    double width = MediaQuery.of(context).size.width;
    // double height = MediaQuery.of(context).size.height;
    return Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: ThemeColors.contractionLastBackground),
        width: width * 0.8,
        height: 100,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      "pastContraction".tr(),
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: ThemeColors.primary),
                    ),
                    Text(
                      '$totalContractions ${"contractions".tr().toLowerCase()}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    durationColumn(
                        DateFormat.ms().format(duration.add(Duration(
                            milliseconds:
                                contractionSessionEntity.averageDuration))),
                        'duration'.tr().toLowerCase()),
                    durationColumn("${contractionSessionEntity.averageFrequency} / ${"min".tr()}", 'frequency'.tr().toLowerCase())
                  ],
                ),
              )
            ],
          ),
        ));
  }

  Column durationColumn(String value, String text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text(value,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: ThemeColors.primary)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('avg'.tr(), style: const TextStyle(fontSize: 12)),
            Text(
              text,
              style: const TextStyle(fontSize: 12),
            )
          ],
        ),
      ],
    );
  }
}
