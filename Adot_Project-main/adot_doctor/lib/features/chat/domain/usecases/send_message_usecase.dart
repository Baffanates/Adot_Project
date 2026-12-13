import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
// import 'package:adot_doctor/features/chat/domain/entities/chat_user_entity.dart';
import 'package:adot_doctor/features/chat/domain/repositories/chat_repositiories.dart';
import 'package:dartz/dartz.dart';

class SendMessageUsecase extends UseCase<void, SendMessageParams> {
  ChatRepository chatRepository;
  SendMessageUsecase(this.chatRepository);

  @override
  Future<Either<Failure, void>> call(SendMessageParams params) =>
      chatRepository.sendMessage(params);
}

class SendMessageParams {
  String content;
  String recieverId;
  String chatId;

  SendMessageParams({
    required this.content,
    required this.recieverId,
    required this.chatId,
  });
}
