import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/features/chat/domain/entities/message_entity.dart';
import 'package:adot_mobile/features/chat/presentation/bloc/chat_bloc/chat_bloc.dart';
import 'package:adot_mobile/features/chat/presentation/widget/chat_welcome_card.dart';
import 'package:adot_mobile/features/chat/presentation/widget/chat_message_textfielld.dart';
import 'package:adot_mobile/features/chat/presentation/widget/chat_message_widget.dart';
import 'package:adot_mobile/features/chat/presentation/widget/chat_message_widget_loading.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  List<dynamic> chatHistory = [];
  List<Message> chatMessages = [];
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    void onUserChatSubmit(String userMessage) {
      setState(() {
        chatMessages.add(
          Message(content: userMessage, isMessageFromUser: true),
        );
      });
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }

    void onAIChatResponse(String aiChat) {
      setState(() {
        chatMessages.add(
          Message(content: aiChat, isMessageFromUser: false),
        );
      });
      Future.delayed(const Duration(milliseconds: 300), () {
        _scrollController.animateTo(_scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      });
    }

    return MultiBlocListener(
      listeners: [
        BlocListener<ChatBloc, ChatState>(
          listener: (context, state) {
            if (state is SendChatState && state.status == ChatStatus.loading) {
              onAIChatResponse("loading");
            }

            if (state is SendChatState && state.status == ChatStatus.loaded) {
              chatMessages.removeAt(chatMessages.length - 1);

              onAIChatResponse(state.chatResponse!.chatHistoryObj![
                  state.chatResponse!.chatHistoryObj!.length - 1][1]);

              chatHistory = state.chatResponse!.chatHistoryObj!;
            }
            if (state is SendChatState && state.status == ChatStatus.error) {
              chatMessages.removeAt(chatMessages.length - 1);
            }
          },
        ),
      ],
      child: buildWidget(onUserChatSubmit),
    );
  }

  Widget buildWidget(Function(String) onSubmit) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 48,
              height: 48,
              child: Image.asset(AppImages.botIcon),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Adot AI Bot',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'chatHeaderText'.tr(),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
        backgroundColor: ThemeColors.primary,
        leading: InkWell(
          onTap: () {
            context.pop();
          },
          child: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                color: const Color(0xFFEEEFF3),
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        vertical: 24, horizontal: 12),
                    color: const Color(0xFFEEEFF3),
                    child: chatMessages.isNotEmpty
                        ? Column(
                            children: List.generate(
                              chatMessages.length,
                              (index) =>
                                  chatMessages[index].content == 'loading'
                                      ? MessageWidgetLoading(
                                          isMyMessage: false,
                                          time: chatMessages[index].time,
                                        )
                                      : MessageWidget(
                                          messageContent:
                                              chatMessages[index].content,
                                          isMyMessage: chatMessages[index]
                                              .isMessageFromUser,
                                          time: chatMessages[index].time,
                                        ),
                            ),
                          )
                        : const SizedBox(
                            // height: ,
                            // width: double.infinity,
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.center,
                                  child: ChatWelcomeCard(),
                                ),
                              ],
                            ),
                          ),
                  ),
                ),
              ),
            ),
            MessageInputField(
                questionId: '',
                chatMessages: chatMessages,
                onSubmit: onSubmit,
                chatHistory: chatHistory
                // isChatWithContent: widget.isChatWithContent,
                ),
          ],
        ),
      ),
    );
  }
}
