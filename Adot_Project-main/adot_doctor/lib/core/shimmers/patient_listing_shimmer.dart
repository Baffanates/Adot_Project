import 'package:adot_doctor/core/shimmers/custom_shimmer.dart';
import 'package:flutter/material.dart';

class PatientListingShimmer extends StatelessWidget {
  int count;
  PatientListingShimmer({this.count = 6, super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [...generateShimer()],
        ),
      ),
    );
  }

  List<Widget> generateShimer() {
    List<Widget> shimmerList = [];
    for (int i = 0; i < count; i++) {
      shimmerList.add(_shimmerRow());
      shimmerList.add(Divider());
    }
    return shimmerList;
  }

  Row _shimmerRow() {
    return Row(
      children: [
        CustomShimmer(
          width: 60,
          height: 60,
          borderRadius: 60,
        ),
        SizedBox(
          width: 10,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomShimmer(
              width: 100,
              height: 15,
              borderRadius: 10,
            ),
            SizedBox(
              height: 10,
            ),
            CustomShimmer(
              width: 50,
              height: 15,
              borderRadius: 10,
            ),
          ],
        ),
        Expanded(child: SizedBox()),
        CustomShimmer(
          width: 50,
          height: 15,
          borderRadius: 10,
        ),
        SizedBox(
          width: 10,
        )
      ],
    );
  }
}
