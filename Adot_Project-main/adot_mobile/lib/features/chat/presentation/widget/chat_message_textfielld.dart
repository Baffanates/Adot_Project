import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_entity.dart';
import 'package:adot_mobile/features/chat/domain/entities/message_entity.dart';
import 'package:adot_mobile/features/chat/presentation/bloc/chat_bloc/chat_bloc.dart';
import 'package:adot_mobile/features/chat/presentation/widget/chat_animated_three_dot.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class MessageInputField extends StatefulWidget {
  const MessageInputField(
      {super.key,
      required this.questionId,
      required this.chatMessages,
      required this.onSubmit,
      required this.chatHistory});

  final String questionId;
  final List<Message> chatMessages;
  final Function(String) onSubmit;
  final List<dynamic> chatHistory;

  @override
  State<MessageInputField> createState() => _MessageInputFieldState();
}

class _MessageInputFieldState extends State<MessageInputField> {
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEEEFF3),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      child: Row(
        children: [
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxHeight: 120,
              ),
              child: TextField(
                controller: _messageController,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.all(12),
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'askQuestion'.tr(),
                  border: const OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 24),
          BlocBuilder<ChatBloc, ChatState>(
            builder: (context, state) {
              if (state is SendChatState &&
                  state.status == ChatStatus.loading) {
                return AnimatedDots();
              }
              return InkWell(
                onTap: () {
                  context.read<ChatBloc>().add(
                        SendChatEvent(
                          chatBody: ChatBody(
                              userQuestion: _messageController.text,
                              chatHistory: widget.chatHistory),
                        ),
                      );

                  widget.onSubmit(_messageController.text);
                  _messageController.text = '';
                  FocusScope.of(context).unfocus();
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: ThemeColors.primary,
                  ),
                  child: const Icon(
                    Icons.send_rounded,
                    color: Colors.white,
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
