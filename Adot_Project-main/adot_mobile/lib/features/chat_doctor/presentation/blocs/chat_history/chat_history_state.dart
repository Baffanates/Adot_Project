part of 'chat_history_bloc.dart';

@immutable
sealed class ChatHistoryState extends Equatable {}

final class ChatHistoryInitial extends ChatHistoryState {
  @override
  List<Object> get props => [];
}

final class ChatHistoryLoading extends ChatHistoryState {
  @override
  List<Object> get props => [];
}

final class ChatHistorySuccess extends ChatHistoryState {
  GetChatHistoryUsecaseParams params;
  ChatList chatList;

  ChatHistorySuccess({required this.chatList, required this.params});
  @override
  List<Object> get props => [chatList, params];
}

final class ChatHistoryError extends ChatHistoryState {
  String error;

  ChatHistoryError({required this.error});
  @override
  List<Object> get props => [error];
}
