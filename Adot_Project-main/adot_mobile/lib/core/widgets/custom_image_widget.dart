import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CustomImageWidget extends StatelessWidget {
  CustomImageWidget(
      {super.key,
      required this.imageUrl,
      this.borderRadius = 20,
      required this.height,
      required this.width});

  String imageUrl;
  double borderRadius;
  double height;
  double width;

  Shimmer _imageShimmer(double width, double height) {
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      baseColor: const Color.fromARGB(255, 236, 235, 235),
      highlightColor: const Color(0xffF9F8F8),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: ClipRect(
          child: CachedNetworkImage(
        imageBuilder: (context, imageProvider) => Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
          ),
        ),
        placeholder: (context, url) => _imageShimmer(width, height),
        errorWidget: (context, url, error) => Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color : ThemeColors.errorBack
          ),
          child: Padding(
            padding: const EdgeInsets.all(30.0),
          child: Image.asset(AppImages.errorImage),
          ),
        ),
        errorListener: (value) => {print(value)},
        imageUrl: imageUrl,
      )),
    );
  }
}
