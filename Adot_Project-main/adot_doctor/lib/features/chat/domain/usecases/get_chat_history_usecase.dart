import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/chat/domain/entities/chat_list_entity.dart';
import 'package:adot_doctor/features/chat/domain/repositories/chat_repositiories.dart';
import 'package:dartz/dartz.dart';

class GetChatHistoryUsecase
    extends UseCase<List<ChatList>, GetChatHistoryUsecaseParams> {
  ChatRepository chatRepository;
  GetChatHistoryUsecase(this.chatRepository);

  @override
  Future<Either<Failure, List<ChatList>>> call(
          GetChatHistoryUsecaseParams params) =>
      chatRepository.getChatHistory(params.chatId, params.pageNumber);
}

class GetChatHistoryUsecaseParams {
  String chatId;
  int pageNumber;
  GetChatHistoryUsecaseParams({required this.chatId, this.pageNumber = 1});
}
