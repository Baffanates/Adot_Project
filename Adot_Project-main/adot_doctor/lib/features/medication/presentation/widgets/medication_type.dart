import 'package:adot_doctor/core/colors/colors.dart';
import 'package:flutter/material.dart';

class MedicationType extends StatelessWidget {
  bool isSelected;
  String image;

  MedicationType({
    super.key,
    required this.isSelected,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Container(
      padding: const EdgeInsets.all(10),
      width: height * 0.07,
      height: height * 0.07,
      decoration: BoxDecoration(
        color: isSelected ? ThemeColors.primary : ThemeColors.coolGray200,
        shape: BoxShape.circle,
      ),
      child: Image.asset(image),
    );
  }
}
