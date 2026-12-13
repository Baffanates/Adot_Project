part of 'chat_user_bloc.dart';

@immutable
sealed class ChatUserState extends Equatable {}

final class ChatUserInitial extends ChatUserState {
  @override
  List<Object> get props => [];
}

final class ChatUserLoading extends ChatUserState {
  @override
  List<Object> get props => [];
}

final class ChatUserSuccess extends ChatUserState {
  List<ChatUser> users;

  ChatUserSuccess(this.users);
  @override
  List<Object> get props => [users];
}

final class ChatUserError extends ChatUserState {
  String error;

  ChatUserError(this.error);
  @override
  List<Object> get props => [error];
}
