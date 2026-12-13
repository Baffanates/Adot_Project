
import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:flutter/material.dart';

class AuthenticationBloodTypeSelection extends StatefulWidget {
  AuthenticationBloodTypeSelection({
    Key? key, // Fix the key parameter here
    required this.selectedBloodType,
    required this.onTap,
    required this.header,
  }) : super(key: key);

  int? selectedBloodType;
  Function onTap;
  Widget header;

  @override
  State<AuthenticationBloodTypeSelection> createState() =>
      _AuthenticationBloodTypeSelectionState();
}

class _AuthenticationBloodTypeSelectionState
    extends State<AuthenticationBloodTypeSelection> {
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
            children: List.generate(bloodTypes.length, (index) {
              return GestureDetector(
                onTap: () => widget.onTap(index),
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
                  width: 50.0,
                  height: 50.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.selectedBloodType != null &&
                            widget.selectedBloodType == index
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
                          bloodTypes[index],
                          style: TextStyle(
                            color: widget.selectedBloodType != null &&
                                    widget.selectedBloodType == index
                                ? Colors.white // Selected week color
                                : ThemeColors.primary,
                            fontWeight: FontWeight.bold,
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
