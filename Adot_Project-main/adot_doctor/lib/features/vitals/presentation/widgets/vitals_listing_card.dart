import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:flutter/material.dart';

class VitalsListingCard extends StatelessWidget {
  final String title;
  final String status;
  final String value;
  final String date;
  final String icon;
  final VoidCallback onpressed;

  const VitalsListingCard(
      {required this.title,
      required this.status,
      required this.value,
      required this.date,
      required this.icon,
      required this.onpressed,
      super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpressed,
      child: Container(
        // height: 200,
        // margin: EdgeInsets.symmetric(horizontal: 20),
        padding: EdgeInsets.all(16),
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: ThemeColors.lightGrey),
        child: Row(
          children: [
            Container(
                padding: EdgeInsets.all(5),
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                    color: ThemeColors.lightGrey2,
                    borderRadius: BorderRadius.circular(50)),
                child: Image.asset(icon)),
            SizedBox(
              width: 10,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: CustomTextStyle.bodyGray,
                ),
                SizedBox(height: 10),
                Text(
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    value,
                    style: CustomTextStyle.titleBlack2)
              ],
            ),
            Expanded(
              child: SizedBox(),
            ),
            Column(
              children: [
                Row(
                  children: [
                    Text(status, style: CustomTextStyle.bodyGray),
                    SizedBox(
                      width: 10,
                    ),
                    Icon(
                      Icons.circle,
                      color: status == 'Normal' ? Colors.green : Colors.red,
                      size: 16,
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Text(date, style: CustomTextStyle.blackTextSmall)
              ],
            )
          ],
        ),
      ),
    );
  }
}
