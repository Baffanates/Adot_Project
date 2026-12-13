import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/chat/domain/entities/chat_list_entity.dart';
import 'package:adot_doctor/features/chat/domain/entities/chat_user_entity.dart';
import 'package:adot_doctor/features/chat/domain/usecases/send_message_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<ChatUser>>> getChatUsers();
  Future<Either<Failure, List<ChatList>>> getChatHistory(
      String chatId, int page);
  Future<Either<Failure, void>> sendMessage(SendMessageParams sendParams);
}
