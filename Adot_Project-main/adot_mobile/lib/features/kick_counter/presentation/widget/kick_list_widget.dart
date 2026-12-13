import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

/// Widget that displays the list of kicks

class KickListWidget extends StatelessWidget {
  const KickListWidget({
    super.key,
    required this.entity,
  });

  final List<KickEntity> entity;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        physics: AlwaysScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: entity.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    index % 2 == 0
                        ? Image.asset(
                            AppImages.kickLeft,
                            width: 15,
                          )
                        : Image.asset(
                            AppImages.kickRight,
                            width: 15,
                          ),
                    const SizedBox(
                      width: 15,
                    ),
                    Text(
                      DateFormat.MMMd().format(entity[index].createdAt!),
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.bold, fontSize: 15),
                    )
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '${entity[index].count}',
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    const SizedBox(
                      width: 15,
                    ),
                  ],
                )
              ],
            ),
          );
        });
  }
}
