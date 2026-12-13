import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/chat/domain/repository/chat_repository.dart';
import 'package:adot_mobile/features/chat_doctor/domain/repositories/chat_repositiories.dart';
import 'package:dartz/dartz.dart';

class SendMessageUsecase extends UseCase<void, SendMessageParams> {
  DoctorChatRepository chatRepository;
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
