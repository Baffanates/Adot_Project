part of 'chat_history_bloc.dart';

@immutable
sealed class ChatHistoryEvent {}

class GetChatHistoryEvent extends ChatHistoryEvent {
  final String chatId;
  GetChatHistoryEvent({required this.chatId});
}

class UpdateChatHistoryEvent extends ChatHistoryEvent {
  List<ChatList> chatList;
  UpdateChatHistoryEvent({required this.chatList});
}

class GetChatHistoryEventWithPage extends ChatHistoryEvent {
  GetChatHistoryEventWithPage();
}
