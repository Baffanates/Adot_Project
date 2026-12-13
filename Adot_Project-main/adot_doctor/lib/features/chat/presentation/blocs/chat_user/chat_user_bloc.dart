import 'dart:async';

import 'package:adot_doctor/features/chat/domain/entities/chat_user_entity.dart';
import 'package:adot_doctor/features/chat/domain/usecases/get_chat_user_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'chat_user_event.dart';
part 'chat_user_state.dart';

class ChatUserBloc extends Bloc<ChatUserEvent, ChatUserState> {
  GetChatUserUsecase getChatUserUsecase;

  ChatUserBloc({required this.getChatUserUsecase}) : super(ChatUserInitial()) {
    on<GetChatUserEvent>(getChatUserEvent);
    on<UpdateChatUserEvent>(updateChatUserEvent);
  }

  FutureOr<void> getChatUserEvent(
      GetChatUserEvent event, Emitter<ChatUserState> emit) async {
    emit(ChatUserLoading());
    final chatUser = await getChatUserUsecase.call(GetChatUserUsecaseParams());
    chatUser.fold((l) => emit(ChatUserError(l.errorMessage)),
        (r) => emit(ChatUserSuccess(r)));
  }

  FutureOr<void> updateChatUserEvent(
      UpdateChatUserEvent event, Emitter<ChatUserState> emit) async {
    emit(ChatUserLoading());
    emit(ChatUserSuccess(event.chatUser));
  }
}
