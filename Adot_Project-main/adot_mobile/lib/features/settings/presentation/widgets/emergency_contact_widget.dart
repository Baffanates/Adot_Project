import 'package:adot_mobile/core/colors/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_fonts/google_fonts.dart';

class EmergencyContact extends StatelessWidget {
  String title;
  String phoneNo;
  String map;
  EmergencyContact(
      {Key? key, required this.title, required this.phoneNo, required this.map})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        _makePhoneCall(phoneNo);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "open".tr(),
                  style: GoogleFonts.inter(
                    color: ThemeColors.primary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  "openHours".tr(),
                  style: GoogleFonts.inter(
                    color: ThemeColors.hoursColor,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                )
              ],
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: width * 0.8,
              child: Row(
                children: [
                  SizedBox(
                    width: width * 0.5,
                    child: Text(
                      title,
                      style: GoogleFonts.inter(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.phone,
                        color: ThemeColors.subTextColor),
                    onPressed: () {
                      _makePhoneCall(phoneNo);
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.location_on_outlined,
                        color: ThemeColors.subTextColor),
                    onPressed: () {
                      _openMap(map);
                    },
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> _makePhoneCall(String phoneNo) async {
    final String telUri = 'tel:$phoneNo';
    if (await canLaunch(telUri)) {
      await launch(telUri);
    } else {
      throw 'Could not launch $telUri';
    }
  }

  Future<void> _openMap(String mapLink) async {
    final double latitude = -3.823216;
    final double longitude = -38.481700;

    try {
      if (await canLaunch(mapLink)) {
        await launch(mapLink);
      } else {
        throw 'Could not launch $mapLink';
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
