import 'dart:ui';

import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PregnancyInformationPlaceHolder extends StatefulWidget {
  const PregnancyInformationPlaceHolder({super.key});

  @override
  State<PregnancyInformationPlaceHolder> createState() =>
      _PregnancyInformationPlaceHolderState();
}

class _PregnancyInformationPlaceHolderState
    extends State<PregnancyInformationPlaceHolder> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '--',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'rd',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFeatures: [FontFeature.superscripts()],
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'trimester'.tr(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: Color.fromRGBO(255, 238, 244, 1),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 20,
              ),
              SizedBox(
                width: width * 0.4,
                height: width * 0.4,
                child: Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    CircularProgressIndicator(
                      strokeCap: StrokeCap.round,
                      value: 0,
                      strokeWidth:
                          18, // Set the thickness of the progress indicator
                      backgroundColor: const Color.fromRGBO(255, 176, 203,
                          1), // Set the background color of the progress indicator
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors
                          .white), // Set the color of the progress indicator
                    ),
                    Image.asset(AppImages.dashboardBabyImage),
                  ],
                ),
              ),
              const SizedBox(
                width: 20,
              ),
              Expanded(
                child: Column(
                  children: [
                    const Text(
                      '--',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "babySize".tr(),
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: Color.fromRGBO(255, 238, 244, 1),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 30,
          ),
          Text(
            "--- ${"months".tr()} ${"and".tr()} --- ${"days".tr()} ${"left".tr()}", // Place "trimester" on a new line
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color.fromRGBO(255, 238, 244, 1),
            ),
          ),
        ],
      ),
    );
  }
}
