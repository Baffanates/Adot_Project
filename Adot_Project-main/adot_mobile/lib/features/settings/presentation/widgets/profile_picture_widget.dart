import 'dart:io';

import 'package:adot_mobile/core/widgets/custom_image_widget.dart';
import 'package:flutter/material.dart';

class ProfilePictureWidget extends StatelessWidget {
  final String image;
  final double width;
  final double height;
  final Color color;

  ProfilePictureWidget(
      {Key? key,
      required this.image,
      required this.width,
      required this.height,
      required this.color})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 25),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        shape: BoxShape.circle, // Set the shape to a circle
        border: Border.all(
          color: color,
          width: 2.0,
        ),
      ),
      width: width,
      height: height,
      child: ClipOval(
          child: image == ''
              ? Icon(
                  Icons.person,
                  size: height / 2.2,
                  color: color,
                )
              : image.contains("http")
                  ? CustomImageWidget(
                      imageUrl: image, height: height, width: width)
                  : Image.file(
                      File(image),
                      fit: BoxFit.cover,
                    )),
    );
  }
}
