
import 'package:adot_doctor/core/shimmers/custom_shimmer.dart';
import 'package:flutter/material.dart';

class ReferencesShimmer extends StatelessWidget {
  const ReferencesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 15, left: 20, right: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: CustomShimmer(
              height: 100,
              borderRadius: 16,
            ),
          );
        },
        itemCount: 10);
  }
}
