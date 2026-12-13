part of 'online_user_bloc.dart';

@immutable
sealed class OnlineUserEvent {}

class GetOnlineUser extends OnlineUserEvent {
  List<String> onlineUsers;

  GetOnlineUser(this.onlineUsers);
}
