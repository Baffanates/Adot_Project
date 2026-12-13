import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:flutter/material.dart';

class MeasurementToolCard extends StatelessWidget {
  String iconUrl;
  String toolName;
  String date;
  List<Widget> measurementValues;
  Function onSeeMore;

  MeasurementToolCard(
      {required this.iconUrl,
      required this.toolName,
      required this.date,
      required this.measurementValues,
      required this.onSeeMore,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: ThemeColors.lightGrey2),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.all(10),
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                      color: ThemeColors.prime10,
                      borderRadius: BorderRadius.circular(50)),
                  child: Image.asset(iconUrl)),
              SizedBox(
                width: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    toolName,
                    style: CustomTextStyle.titleBlack2,
                  ),
                  SizedBox(height: 10),
                  Text(date, style: CustomTextStyle.bodyGray)
                ],
              ),
              Expanded(
                child: SizedBox(),
              ),
              TextButton(
                child: Text(
                  'See More',
                  style: CustomTextStyle.bodyPrimary,
                ),
                onPressed: () => onSeeMore(),
              )
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Container(
            height: 1,
            color: ThemeColors.lightPrimary,
          ),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // spacing: 20,
            children: [...measurementValues],
          ),
          SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }
}
