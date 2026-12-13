import 'package:adot_doctor/core/shimmers/custom_shimmer.dart';
import 'package:flutter/material.dart';

class ShimmerNote extends StatelessWidget {
  int count;
  ShimmerNote({this.count = 1, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [...getShimmerList(context)],
    );
  }

  List<Widget> getShimmerList(context) {
    List<Widget> shimmerList = [];
    for (int i = 0; i < count; i++) {
      Widget wid = Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomShimmer(
                width: MediaQuery.of(context).size.width * 0.85, height: 100),
          ),
        ],
      );
      shimmerList.add(wid);
    }
    return shimmerList;
  }
}
