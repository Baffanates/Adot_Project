import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChatFloatingButtonWidget extends StatelessWidget {
  const ChatFloatingButtonWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: ThemeColors.primary,
        onPressed: () {
          context.push(RouteNames.chatRoute);
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(AppImages.botIcon),
        ));
  }
}
