import 'dart:async';

import 'package:adot_doctor/features/chat/domain/entities/chat_list_entity.dart';
import 'package:adot_doctor/features/chat/domain/usecases/get_chat_history_usecase.dart';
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
    final result = await getChatHistoryUsecase
        .call(GetChatHistoryUsecaseParams(chatId: event.chatId));
    result.fold(
        (l) => emit(ChatHistoryError(error: l.errorMessage)),
        (r) => emit(ChatHistorySuccess(
            chatList: r,
            params: GetChatHistoryUsecaseParams(
                chatId: event.chatId, pageNumber: 1))));
  }

  FutureOr<void> updateChatHistory(
      UpdateChatHistoryEvent event, Emitter<ChatHistoryState> emit) async {
    ChatHistorySuccess prevMessage = state as ChatHistorySuccess;
    emit(ChatHistoryLoading());

    emit(ChatHistorySuccess(
        chatList: event.chatList, params: prevMessage.params));
  }

  FutureOr<void> getChatHistoryWithPage(
      GetChatHistoryEventWithPage event, Emitter<ChatHistoryState> emit) async {
    ChatHistorySuccess prevMessage = state as ChatHistorySuccess;
    prevMessage.params.pageNumber++;
    final result = await getChatHistoryUsecase.call(GetChatHistoryUsecaseParams(
        chatId: prevMessage.params.chatId,
        pageNumber: prevMessage.params.pageNumber));
    result.fold(
        (l) => ChatHistoryError(error: l.errorMessage),
        (r) => emit(ChatHistorySuccess(
            chatList: [...prevMessage.chatList, ...r],
            params: prevMessage.params)));
  }
}
