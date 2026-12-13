import 'package:flutter/material.dart';

// ignore: must_be_immutable
class OnboardingImage extends StatelessWidget {
  String path;
  OnboardingImage({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.1),
      child: Image.asset(path),
    );
  }
}
