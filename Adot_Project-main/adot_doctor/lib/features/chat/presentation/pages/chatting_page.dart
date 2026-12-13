import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/core/shimmers/chat_shimmer.dart';
import 'package:adot_doctor/core/widgets/custom_snackbar.dart';
import 'package:adot_doctor/features/chat/data/data_source/chat_socket_data.dart';
import 'package:adot_doctor/features/chat/data/data_source/socket_method.dart';
import 'package:adot_doctor/features/chat/domain/entities/chat_list_entity.dart';
import 'package:adot_doctor/features/chat/domain/entities/chat_user_entity.dart';
import 'package:adot_doctor/features/chat/domain/usecases/send_message_usecase.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/chat_history/chat_history_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/chat_user/chat_user_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/online_user/online_user_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/send_message/send_message_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/widgets/loading_animation_widget.dart';
import 'package:chat_bubbles/chat_bubbles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChattingPage extends StatefulWidget {
  ChatUser chatUser;
  ChattingPage({required this.chatUser, super.key});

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
    socketClient = SocketClient.instance;
    socketMethod.recieveMessage(context, widget.chatUser.id);
    socketMethod.isOnline(context);
    _scrollController.addListener(_onScroll);
    context
        .read<ChatHistoryBloc>()
        .add(GetChatHistoryEvent(chatId: widget.chatUser.id));
    // print(widget.chatUser.id);
    widget.chatUser.participants[1].unreadCount = 0;
    ChatUserBloc chatUserBloc = context.read<ChatUserBloc>();
    final successState = chatUserBloc.state as ChatUserSuccess;

    context
        .read<ChatUserBloc>()
        .add(UpdateChatUserEvent(chatUser: successState.users));
  }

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
  void dispose() {
    super.dispose();
  }

  String userId = UserSimplePrefernce.getUserId() ?? '';

  @override
  Widget build(BuildContext context) {
    ChatHistoryBloc chatHistoryBloc =
        BlocProvider.of<ChatHistoryBloc>(context, listen: true);

    TextEditingController textController = TextEditingController();
    return BlocListener<SendMessageBloc, SendMessageState>(
      listener: (context, state) {
        if (state is SendMessageSuccess) {
          final st = chatHistoryBloc.state as ChatHistorySuccess;
          final chatList = st.chatList;
          print(widget.chatUser.participants[0].user.id);
          print(widget.chatUser.participants[1].id);
          bool isMessageAdded = false;
          for (var element in chatList) {
            if (element.id.month == DateTime.now().month &&
                element.id.day == DateTime.now().day) {
              isMessageAdded = true;
              element.messages.insert(
                  0,
                  Message(
                      id: '',
                      sender: widget.chatUser.participants[1].user.id,
                      receiver: widget.chatUser.participants[0].user.id,
                      senderType: 'doctor',
                      receiverType: 'user',
                      conversation: '',
                      content: textController.text,
                      createdAt: DateTime.now(),
                      updatedAt: DateTime.now(),
                      v: 1));
            }
          }
          !isMessageAdded
              ? chatList.add(ChatList(
                  id: Id(
                      year: DateTime.now().year,
                      month: DateTime.now().month,
                      day: DateTime.now().day),
                  messages: [
                      Message(
                          id: '',
                          sender: widget.chatUser.participants[1].user.id,
                          receiver: widget.chatUser.participants[0].user.id,
                          senderType: 'doctor',
                          receiverType: 'user',
                          conversation: '',
                          content: textController.text,
                          createdAt: DateTime.now(),
                          updatedAt: DateTime.now(),
                          v: 1)
                    ]))
              : null;
          textController.clear();
          // FocusScope.of(context).unfocus();
          context
              .read<ChatHistoryBloc>()
              .add(UpdateChatHistoryEvent(chatList: chatList));
        }
        if (state is SendMessageError) {
          customSnackBar('Message not sent');
        }
      },
      child: Scaffold(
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
                color: ThemeColors.coolGray200),
            child: Row(
              children: [
                Icon(Icons.emoji_emotions_outlined),
                SizedBox(width: 16),
                Expanded(
                  child: TextField(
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
                      return AnimatedDots();
                    }
                    return IconButton(
                        onPressed: () {
                          context
                              .read<SendMessageBloc>()
                              .add(SendMessageEventImpl(
                                  params: SendMessageParams(
                                content: textController.text,
                                recieverId:
                                    widget.chatUser.participants[0].user.id,
                                chatId: widget.chatUser.id,
                              )));
                        },
                        icon: Icon(
                          Icons.send,
                          color: ThemeColors.coolGray400,
                        ));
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
                    IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back)),
                    CircleAvatar(
                      backgroundImage: AssetImage(AppImages.womanAvater),
                    ),
                    SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            '${widget.chatUser.participants[0].user.firstName} ${widget.chatUser.participants[0].user.lastName}'),
                        BlocBuilder<OnlineUserBloc, OnlineUserState>(
                          builder: (context, state) {
                            if (state is OnlineUserSuccess) {
                              // print(state.onlineUsers);
                              // print(widget.chatUser.participants[0].user.id);
                              // print(state.onlineUsers.contains(
                              //     widget.chatUser.participants[0].user.id));

                              if (state.onlineUsers.contains(
                                  widget.chatUser.participants[0].user.id)) {
                                return Text('Online');
                              }
                              return Text('Offline');
                            }
                            return Text('Connecting...');
                          },
                        )
                      ],
                    ),
                    Expanded(child: Container()),
                    IconButton(onPressed: () {}, icon: Icon(Icons.call)),
                    IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
                  ],
                ),
                SizedBox(height: 16),
                Divider(),
                BlocBuilder<ChatHistoryBloc, ChatHistoryState>(
                  builder: (context, state) {
                    if (state is ChatHistoryLoading) {
                      return Expanded(child: ChatShimmer());
                    }
                    if (state is ChatHistorySuccess) {
                      // final chatL = state.chatList;
                      final chatList = state.chatList;

                      return Expanded(
                        child: RefreshIndicator(
                          onRefresh: () async {},
                          child: ListView.builder(
                            controller: _scrollController,
                            physics: BouncingScrollPhysics(),
                            itemCount: chatList.length,
                            reverse: true,
                            itemBuilder: (context, index) {
                              return Column(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        color: ThemeColors.coolGray200,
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
                                                          .sender);
                                        }),
                                  )
                                ],
                              );
                            },
                          ),
                        ),
                      );
                    }
                    if (state is ChatHistoryError) {
                      return Text(state.error);
                    }
                    return Container();
                  },
                )
              ],
            ),
          )),
    );
  }

  Widget messageContainer(String senderId, String message, bool showTail) {
    print(senderId);

    return BubbleSpecialThree(
      text: message,
      isSender: senderId == userId ? true : false,
      tail: showTail,
      color:
          senderId == userId ? ThemeColors.primary : ThemeColors.lightPrimary,
      textStyle: senderId == userId
          ? CustomTextStyle.whiteTextMedium
          : CustomTextStyle.titleBlack3,
    );
  }
}
