import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_entity.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_response.dart';
import 'package:dartz/dartz.dart';

abstract class ChatRepository {
  Future<Either<Failure, ChatResponse>> getAiResponse(
      {required ChatBody chatBody});
}
