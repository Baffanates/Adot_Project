import 'dart:math';

import 'package:adot_doctor/features/chat/data/data_source/chat_socket_data.dart';
import 'package:adot_doctor/features/chat/domain/entities/chat_list_entity.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/chat_history/chat_history_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/chat_user/chat_user_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/online_user/online_user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SocketMethod {
  final _socketClient = SocketClient.instance.socket!;
  void recieveMessage(BuildContext context, String? chatId) {
    ChatHistoryBloc chatHistoryBloc = context.read<ChatHistoryBloc>();
    ChatUserBloc chatUserBloc = context.read<ChatUserBloc>();

    _socketClient.on('message', (data) {
      print(data);
      if (chatUserBloc.state is ChatUserSuccess) {
        if (chatId == null || chatId != data['conversation']) {
          final chatUsersSuccess = chatUserBloc.state as ChatUserSuccess;
          final chatUsers = chatUsersSuccess.users;
          for (var element in chatUsers) {
            print(element.id);
            print(data['conversation']);
            if (element.id == data['conversation']) {
              print(true);
              element.latestMessage.content = data['content'];
              element.latestMessage.updatedAt = DateTime.now();
              element.participants[1].unreadCount += 1;
              print(element.participants[1].unreadCount);
              break;
            }
          }
          context
              .read<ChatUserBloc>()
              .add(UpdateChatUserEvent(chatUser: chatUsers));
        } else {
          Message message = Message(
              conversation: data['conversation'],
              receiverType: data['receiverType'],
              senderType: data['senderType'],
              content: data['content'],
              sender: data['sender'],
              receiver: data['receiver'],
              updatedAt: DateTime.now());

          final st = chatHistoryBloc.state as ChatHistorySuccess;
          final chatList = st.chatList;
          print(chatList[0].messages[0]);
          bool isMessageAdded = false;
          for (var element in chatList) {
            if (element.id.month == DateTime.now().month &&
                element.id.day == DateTime.now().day) {
              element.messages.insert(0, message);
              isMessageAdded = true;
            }
          }
          !isMessageAdded
              ? chatList.insert(
                  0,
                  ChatList(
                      id: Id(
                          year: DateTime.now().year,
                          month: DateTime.now().month,
                          day: DateTime.now().day),
                      messages: [message]))
              : null;
          print(chatList[0].messages[0]);
          context
              .read<ChatHistoryBloc>()
              .add(UpdateChatHistoryEvent(chatList: chatList));
          print('state updated');
        }
      }
    });
  }

  void isOnline(BuildContext context) {
    _socketClient.on('getOnlineUsers', (data) {
      List<String> onlineUser = [];
      for (var element in data) {
        print(element);
        onlineUser.add(element);
      }

      context.read<OnlineUserBloc>().add(GetOnlineUser(onlineUser));
    });
  }
}
