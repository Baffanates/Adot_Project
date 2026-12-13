import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';

class ReminderListTile extends StatelessWidget {
  const ReminderListTile({
    super.key,
    required this.height,
    required this.onTap,
    required this.title,
    required this.image,
  });

  final double height;
  final VoidCallback onTap;
  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SizedBox(
        width: height * 0.06,
        height: height * 0.06,
        child: Image.asset(image),
      ),
      onTap: () => onTap(),
      title: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 25.0,
          ),
          margin: const EdgeInsets.symmetric(
            vertical: 5.0,
          ),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 1,
                color: ThemeColors.bottomBorderColor,
              ),
            ),
          ),
          child: Text(title)),
    );
  }
}
