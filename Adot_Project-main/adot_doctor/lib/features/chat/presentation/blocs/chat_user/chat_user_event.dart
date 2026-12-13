part of 'chat_user_bloc.dart';

@immutable
sealed class ChatUserEvent {}

class GetChatUserEvent extends ChatUserEvent {}

class UpdateChatUserEvent extends ChatUserEvent {
  final List<ChatUser> chatUser;

  UpdateChatUserEvent({required this.chatUser});
}
