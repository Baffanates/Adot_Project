import 'package:bloc/bloc.dart';
import 'package:http/http.dart';
import 'package:meta/meta.dart';

part 'online_user_event.dart';
part 'online_user_state.dart';

class OnlineUserBloc extends Bloc<OnlineUserEvent, OnlineUserState> {
  OnlineUserBloc() : super(OnlineUserInitial()) {
    on<GetOnlineUser>(getOnlineUser);
  }

  Future<void> getOnlineUser(
    GetOnlineUser event,
    Emitter<OnlineUserState> emit,
  ) async {
    emit(OnlineUserLoading());
    emit(OnlineUserSuccess(event.onlineUsers));
  }
}
