import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/chat/domain/entities/chat_user_entity.dart';
import 'package:adot_doctor/features/chat/domain/repositories/chat_repositiories.dart';
import 'package:dartz/dartz.dart';

class GetChatUserUsecase
    extends UseCase<List<ChatUser>, GetChatUserUsecaseParams> {
  ChatRepository chatRepository;
  GetChatUserUsecase(this.chatRepository);

  @override
  Future<Either<Failure, List<ChatUser>>> call(
          GetChatUserUsecaseParams params) =>
      chatRepository.getChatUsers();
}

class GetChatUserUsecaseParams {}
