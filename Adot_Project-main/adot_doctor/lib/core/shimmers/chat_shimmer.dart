import 'dart:math';

import 'package:adot_doctor/core/shimmers/custom_shimmer.dart';
import 'package:flutter/material.dart';

class ChatShimmer extends StatelessWidget {
  const ChatShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Random().nextInt(2) % 2 == 0
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: CustomShimmer(
              width: MediaQuery.of(context).size.width * 0.7,
              height: 30,
              borderRadius: 16,
            ),
          );
        },
        itemCount: 16);
  }
}
