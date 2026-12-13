import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerForListing extends StatelessWidget {
  const ShimmerForListing({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 4,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Shimmer.fromColors(
          period: Duration(seconds: 3),
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[200]!,
          child: Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20))),
        ),
      ),
    );
  }
}
