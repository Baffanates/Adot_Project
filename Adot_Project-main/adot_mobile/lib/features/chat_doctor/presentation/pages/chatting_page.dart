import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/core/widgets/customSnackBar.dart';
import 'package:adot_mobile/core/widgets/empty_list_watermark.dart';
import 'package:adot_mobile/features/chat/presentation/widget/chat_animated_three_dot.dart';
import 'package:adot_mobile/features/chat_doctor/data/data_source/chat_socket_data.dart';
import 'package:adot_mobile/features/chat_doctor/data/data_source/socket_method.dart';
import 'package:adot_mobile/features/chat_doctor/domain/entities/chat_list_entity.dart';
import 'package:adot_mobile/features/chat_doctor/domain/usecases/send_message_usecase.dart';
import 'package:adot_mobile/features/chat_doctor/presentation/blocs/chat_history/chat_history_bloc.dart';
import 'package:adot_mobile/features/chat_doctor/presentation/blocs/online_user/online_user_bloc.dart';
import 'package:adot_mobile/features/chat_doctor/presentation/blocs/send_message/send_message_bloc.dart';
import 'package:chat_bubbles/bubbles/bubble_special_three.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class ChattingPage extends StatefulWidget {
  ChattingPage({super.key});

  @override
  State<ChattingPage> createState() => _ChattingPageState();
}

class _ChattingPageState extends State<ChattingPage> {
  SocketClient? socketClient;
  SocketMethod socketMethod = SocketMethod();
  final _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    socketClient = SocketClient.instance;
    socketMethod.recieveMessage(context);
    socketMethod.isOnline(context);
    context.read<ChatHistoryBloc>().add(GetChatHistoryEvent());
  }

  @override
  void dispose() {
    // context.read<ChatHistoryBloc>().close
    super.dispose();
  }

  String userId = UserSimplePrefernce.getUserId() ?? '';

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    return currentScroll >= (maxScroll * 0.95);
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<ChatHistoryBloc>().add(GetChatHistoryEventWithPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    ChatHistoryBloc chatHistoryBloc =
        BlocProvider.of<ChatHistoryBloc>(context, listen: true);

    TextEditingController textController = TextEditingController();
    return MultiBlocListener(
      listeners: [
        BlocListener<SendMessageBloc, SendMessageState>(
          listener: (context, state) {
            if (state is SendMessageError) {
              customSnackBar('messageNotSent'.tr());
            }
            if (state is SendMessageSuccess) {
              final st = chatHistoryBloc.state as ChatHistorySuccess;
              final chatList = st.chatList;
              // print(widget.chatUser.participants[0].user.id);
              // print(widget.chatUser.participants[1].id);
              bool isMessageAdded = false;
              chatList.messages.forEach((element) {
                if (element.id.month == DateTime.now().month &&
                    element.id.day == DateTime.now().day) {
                  isMessageAdded = true;
                  element.messages.insert(
                      0,
                      MessageMessage(
                          id: '',
                          sender: UserSimplePrefernce.getUserId() ?? '',
                          receiver: '',
                          senderType: 'user',
                          receiverType: 'doctor',
                          conversation: '',
                          content: textController.text,
                          createdAt: DateTime.now(),
                          updatedAt: DateTime.now(),
                          v: 1));
                }
              });
              !isMessageAdded
                  ? chatList.messages.insert(
                      0,
                      ChatListMessage(
                          id: Id(
                              day: DateTime.now().day,
                              month: DateTime.now().month,
                              year: DateTime.now().year),
                          messages: [
                            MessageMessage(
                                id: '',
                                sender: UserSimplePrefernce.getUserId() ?? '',
                                receiver: '',
                                senderType: 'user',
                                receiverType: 'doctor',
                                conversation: '',
                                content: textController.text,
                                createdAt: DateTime.now(),
                                updatedAt: DateTime.now(),
                                v: 1)
                          ]))
                  : null;
              textController.clear();
              context
                  .read<ChatHistoryBloc>()
                  .add(UpdateChatHistoryEvent(chatList: chatList));
            }
          },
        ),
      ],
      child: BlocBuilder<ChatHistoryBloc, ChatHistoryState>(
        builder: (context, state) {
          if (state is ChatHistoryLoading) {
            return CircularProgressIndicator();
          }
          if (state is ChatHistoryError) {
            return Scaffold(
              body: Center(
                child: EmptyListWatermark(
                  text: state.error,
                ),
              ),
            );
          }
          if (state is ChatHistorySuccess) {
            Doctor doctorEntity = state.chatList.doctor;
            List<ChatListMessage> chatList = state.chatList.messages;
            // WidgetsBinding.instance.addPostFrameCallback((_) {
            //   _scrollController.animateTo(
            //     _scrollController.position.maxScrollExtent,
            //     duration: const Duration(milliseconds: 100),
            //     curve: Curves.easeOut,
            //   );
            // });

            return Scaffold(
                backgroundColor: Colors.white,
                bottomNavigationBar: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  margin: EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 16,
                      bottom: MediaQuery.of(context).viewInsets.bottom +
                          MediaQuery.of(context).padding.bottom +
                          16),
                  height: 60,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Color.fromRGBO(229, 231, 235, 1)),
                  child: Row(
                    children: [
                      // Icon(Icons.emoji_emotions_outlined),
                      SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          onChanged: (v) {
                            // setState(() {});
                          },
                          controller: textController,
                          decoration: InputDecoration(
                            hintText: 'Type a message',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      BlocBuilder<SendMessageBloc, SendMessageState>(
                        builder: (context, state) {
                          if (state is SendMessageLoading) {
                            return AnimatedDots(
                              color: Colors.grey,
                            );
                          }
                          return IconButton(
                              onPressed: () {
                                if (textController.text.isEmpty) {
                                  return;
                                }

                                context
                                    .read<SendMessageBloc>()
                                    .add(SendMessageEventImpl(
                                        params: SendMessageParams(
                                      content: textController.text,
                                      recieverId: doctorEntity.id,
                                      chatId: doctorEntity.conversationId,
                                    )));
                              },
                              icon: Icon(Icons.send,
                                  color: textController.text.isEmpty
                                      ? Color.fromRGBO(156, 163, 175, 1)
                                      : ThemeColors.primary));
                        },
                      )
                    ],
                  ),
                ),
                body: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      SizedBox(height: 16),
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage(AppImages.botIcon),
                          ),
                          SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  '${doctorEntity.firstName} ${doctorEntity.lastName}',
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                  )),
                              BlocBuilder<OnlineUserBloc, OnlineUserState>(
                                builder: (context, state) {
                                  if (state is OnlineUserSuccess) {
                                    if (state.onlineUsers
                                        .contains(doctorEntity.id)) {
                                      return Text('Online',
                                          style:
                                              GoogleFonts.inter(fontSize: 16));
                                    }
                                    return Text('Offline',
                                        style: GoogleFonts.inter(fontSize: 16));
                                  }

                                  return Text('Connecting...',
                                      style: GoogleFonts.inter(fontSize: 16));
                                },
                              )
                            ],
                          ),
                          Expanded(child: Container()),
                          IconButton(onPressed: () {}, icon: Icon(Icons.call)),
                          IconButton(
                              onPressed: () {}, icon: Icon(Icons.more_vert)),
                        ],
                      ),
                      SizedBox(height: 8),
                      Divider(),
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: () async {},
                          child: ListView.builder(
                            physics: BouncingScrollPhysics(),
                            itemCount: chatList.length,
                            reverse: true,
                            controller: _scrollController,
                            itemBuilder: (context, index) {
                              return Column(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        color: Color.fromRGBO(229, 231, 235, 1),
                                        borderRadius:
                                            BorderRadius.circular(16)),
                                    margin: EdgeInsets.only(bottom: 8, top: 8),
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 16),
                                    child: Text(
                                        '${monthAbbrevations[chatList[index].id.month - 1]} ${chatList[index].id.day}, ${chatList[index].id.year}'),
                                  ),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ListView.builder(
                                        itemCount:
                                            chatList[index].messages.length,
                                        physics: NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        reverse: true,
                                        itemBuilder: (context, i) {
                                          return messageContainer(
                                              chatList[index]
                                                  .messages[i]
                                                  .sender,
                                              chatList[index]
                                                  .messages[i]
                                                  .content,
                                              i == 0 ||
                                                  chatList[index]
                                                          .messages[i]
                                                          .sender !=
                                                      chatList[index]
                                                          .messages[i - 1]
                                                          .sender,
                                              chatList[index]
                                                  .messages[i]
                                                  .updatedAt);
                                        }),
                                  )
                                ],
                              );
                            },
                          ),
                        ),
                      )
                    ],
                  ),
                ));
          }
          return Container();
        },
      ),
    );
  }

  Widget messageContainer(
      String senderId, String message, bool showTail, DateTime? date) {
    print(senderId);

    return BubbleSpecialThree(
        text: message,
        isSender: senderId == userId ? true : false,
        tail: showTail,
        color:
            senderId == userId ? ThemeColors.primary : ThemeColors.lightPrimary,
        textStyle: senderId == userId
            ? GoogleFonts.inter(color: Colors.white, fontSize: 16)
            : GoogleFonts.inter(color: Colors.black, fontSize: 16));
  }
}
