import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_entity.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_response.dart';
import 'package:adot_mobile/features/chat/domain/usecase/chat_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatUsecase chatUsecase;

  ChatBloc({
    required this.chatUsecase,
  }) : super(ChatInitial()) {
    on<SendChatEvent>(_onSendChat);
  }

  void _onSendChat(SendChatEvent event, Emitter<ChatState> emit) async {
    emit(const SendChatState(status: ChatStatus.loading));
    final chatOrFailure = await chatUsecase(
      ChatBody(
        userQuestion: event.chatBody.userQuestion,
        chatHistory: event.chatBody.chatHistory,
      ),
    );
    emit(_failureOrChat(chatOrFailure));
  }

  ChatState _failureOrChat(Either<Failure, ChatResponse> chatOrFailure) {
    return chatOrFailure.fold(
      (l) => const SendChatState(status: ChatStatus.error),
      (chatResponse) => SendChatState(
        status: ChatStatus.loaded,
        chatResponse: chatResponse,
      ),
    );
  }
}
