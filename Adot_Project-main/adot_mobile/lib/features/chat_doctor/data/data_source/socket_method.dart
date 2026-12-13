import 'package:adot_mobile/features/chat_doctor/data/data_source/chat_socket_data.dart';
import 'package:adot_mobile/features/chat_doctor/domain/entities/chat_list_entity.dart';
import 'package:adot_mobile/features/chat_doctor/presentation/blocs/chat_history/chat_history_bloc.dart';
import 'package:adot_mobile/features/chat_doctor/presentation/blocs/online_user/online_user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SocketMethod {
  final _socketClient = SocketClient.instance.socket!;
  void recieveMessage(BuildContext context) {
    ChatHistoryBloc chatHistoryBloc = context.read<ChatHistoryBloc>();
    _socketClient.on('message', (data) {
      print(data);

      MessageMessage message = MessageMessage(
          conversation: data['conversation'],
          receiverType: data['receiverType'],
          senderType: data['senderType'],
          content: data['content'],
          sender: data['sender'],
          receiver: data['receiver'],
          updatedAt: DateTime.now());

      final st = chatHistoryBloc.state as ChatHistorySuccess;
      final chatList = st.chatList;
      print(chatList.messages[0]);
      bool isMessageAdded = false;
      for (var element in chatList.messages) {
        if (element.id.month == DateTime.now().month &&
            element.id.day == DateTime.now().day) {
          element.messages.insert(0, message);
          isMessageAdded = true;
        }
      }
      !isMessageAdded
          ? chatList.messages.insert(
              0,
              ChatListMessage(
                  id: Id(
                      year: DateTime.now().year,
                      month: DateTime.now().month,
                      day: DateTime.now().day),
                  messages: [message]))
          : null;
      print(chatList.messages[0]);
      context
          .read<ChatHistoryBloc>()
          .add(UpdateChatHistoryEvent(chatList: chatList));
      print('state updated');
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
