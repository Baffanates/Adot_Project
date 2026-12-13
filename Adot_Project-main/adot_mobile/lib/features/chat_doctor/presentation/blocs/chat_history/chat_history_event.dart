part of 'chat_history_bloc.dart';

@immutable
sealed class ChatHistoryEvent {}

class GetChatHistoryEvent extends ChatHistoryEvent {
  GetChatHistoryEvent();
}

class GetChatHistoryEventWithPage extends ChatHistoryEvent {
  GetChatHistoryEventWithPage();
}

class UpdateChatHistoryEvent extends ChatHistoryEvent {
  ChatList chatList;
  UpdateChatHistoryEvent({required this.chatList});
}
