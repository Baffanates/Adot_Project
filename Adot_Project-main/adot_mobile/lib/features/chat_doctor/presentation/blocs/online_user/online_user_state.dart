part of 'online_user_bloc.dart';

@immutable
sealed class OnlineUserState {}

final class OnlineUserInitial extends OnlineUserState {}

final class OnlineUserLoading extends OnlineUserState {}

final class OnlineUserSuccess extends OnlineUserState {
  List<String> onlineUsers;

  OnlineUserSuccess(this.onlineUsers);
}

final class OnlineUserError extends OnlineUserState {}
