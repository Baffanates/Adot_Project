import 'dart:async';

import 'package:adot_mobile/features/chat_doctor/domain/entities/chat_list_entity.dart';
import 'package:adot_mobile/features/chat_doctor/domain/usecases/get_chat_history_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:stream_transform/stream_transform.dart';

part 'chat_history_event.dart';
part 'chat_history_state.dart';

EventTransformer<E> throttleDroppablePost<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

class ChatHistoryBloc extends Bloc<ChatHistoryEvent, ChatHistoryState> {
  final GetChatHistoryUsecase getChatHistoryUsecase;
  ChatHistoryBloc(this.getChatHistoryUsecase) : super(ChatHistoryInitial()) {
    on<GetChatHistoryEvent>(getChatHistory);
    on<UpdateChatHistoryEvent>(updateChatHistory);
    on<GetChatHistoryEventWithPage>(getChatHistoryWithPage,
        transformer: throttleDroppablePost(Duration(milliseconds: 200)));
  }

  FutureOr<void> getChatHistory(
      GetChatHistoryEvent event, Emitter<ChatHistoryState> emit) async {
    emit(ChatHistoryLoading());
    final result =
        await getChatHistoryUsecase.call(GetChatHistoryUsecaseParams());
    result.fold(
        (l) => emit(ChatHistoryError(error: l.errorMessage)),
        (r) => emit(ChatHistorySuccess(
            chatList: r, params: GetChatHistoryUsecaseParams(pageNumber: 1))));
  }

  FutureOr<void> updateChatHistory(
      UpdateChatHistoryEvent event, Emitter<ChatHistoryState> emit) async {
    ChatHistorySuccess prevMessage = state as ChatHistorySuccess;
    emit(ChatHistoryLoading());

    emit(ChatHistorySuccess(
        chatList: event.chatList, params: prevMessage.params));
  }

  Future<FutureOr<void>> getChatHistoryWithPage(
      GetChatHistoryEventWithPage event, Emitter<ChatHistoryState> emit) async {
    ChatHistorySuccess prevMessage = state as ChatHistorySuccess;
    prevMessage.params.pageNumber++;
    final result = await getChatHistoryUsecase.call(
        GetChatHistoryUsecaseParams(pageNumber: prevMessage.params.pageNumber));

    result.fold((l) => ChatHistoryError(error: l.errorMessage), (r) {
      // Create a new ChatListEntity with updated messages
      final updatedChatList = ChatList(
        messages: [...prevMessage.chatList.messages, ...r.messages],
        doctor: prevMessage.chatList.doctor,
      );

      // Emit a new ChatHistorySuccess state with the updated ChatListEntity
      return emit(ChatHistorySuccess(
          chatList: updatedChatList, params: prevMessage.params));
    });
  }
}
