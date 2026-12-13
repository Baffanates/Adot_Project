import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_entity.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_response.dart';
import 'package:adot_mobile/features/chat/domain/repository/chat_repository.dart';
import 'package:dartz/dartz.dart';

class ChatUsecase extends UseCase<ChatResponse, ChatBody> {
  final ChatRepository repository;

  ChatUsecase({required this.repository});

  @override
  Future<Either<Failure, ChatResponse>> call(ChatBody params) =>
      repository.getAiResponse(
          chatBody: ChatBody(
              userQuestion: params.userQuestion,
              chatHistory: params.chatHistory));
}
