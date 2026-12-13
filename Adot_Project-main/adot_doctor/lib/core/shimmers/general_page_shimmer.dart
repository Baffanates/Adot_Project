import 'package:adot_doctor/core/shimmers/custom_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class GeneralPageShimmer extends StatelessWidget {
  const GeneralPageShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Shimmer.fromColors(
        direction: ShimmerDirection.ltr,
        baseColor: const Color.fromARGB(255, 236, 235, 235),
        highlightColor: const Color(0xffF9F8F8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _shimmerRow(context),
            SizedBox(height: 25),
            _shimmerRow(context),
            SizedBox(
              height: 50,
            ),
            shimmerColumn(
              MediaQuery.of(context).size.width * 0.9,
              MediaQuery.of(context).size.width * 0.75,
            ),
            SizedBox(height: 25),
            shimmerColumn(
              MediaQuery.of(context).size.width * 0.9,
              MediaQuery.of(context).size.width * 0.75,
            ),
            SizedBox(height: 25),
            shimmerColumn(
              MediaQuery.of(context).size.width * 0.9,
              MediaQuery.of(context).size.width * 0.75,
            ),
            SizedBox(height: 50),
            _shimmerRow(context),
            SizedBox(
              height: 25,
            ),
            SizedBox(height: 15),
            _shimmerRow(context),
          ],
        ),
      ),
    );
  }

  Row _shimmerRow(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        shimmerColumn(MediaQuery.of(context).size.width * 0.3,
            MediaQuery.of(context).size.width * 0.25),
        shimmerColumn(MediaQuery.of(context).size.width * 0.2,
            MediaQuery.of(context).size.width * 0.15),
        shimmerColumn(MediaQuery.of(context).size.width * 0.3,
            MediaQuery.of(context).size.width * 0.25)
      ],
    );
  }

  Column shimmerColumn(double width1, double width2) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomShimmer(
          height: 15,
          width: width1,
          borderRadius: 10,
        ),
        SizedBox(
          height: 10,
        ),
        CustomShimmer(
          height: 15,
          width: width2,
          borderRadius: 10,
        )
      ],
    );
  }
}
