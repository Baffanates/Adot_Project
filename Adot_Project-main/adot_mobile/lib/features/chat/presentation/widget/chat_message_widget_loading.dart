import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/chat/presentation/widget/chat_typing_indicator.dart';
import 'package:flutter/material.dart';

class MessageWidgetLoading extends StatelessWidget {
  const MessageWidgetLoading({
    super.key,
    required this.isMyMessage,
    required this.time,
  });

  final bool isMyMessage;
  final DateTime time;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Align(
      alignment: isMyMessage ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment:
            isMyMessage ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: width * 0.3,
            ),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              color: isMyMessage ? Colors.white : ThemeColors.primary,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(20),
                topRight: const Radius.circular(20),
                bottomLeft: Radius.circular(isMyMessage ? 20 : 0),
                bottomRight: Radius.circular(isMyMessage ? 0 : 20),
              ),
            ),
            child: TypingIndicator(),
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }
}
