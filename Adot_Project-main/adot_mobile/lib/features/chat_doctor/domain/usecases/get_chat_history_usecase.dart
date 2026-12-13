import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/chat/domain/repository/chat_repository.dart';
import 'package:adot_mobile/features/chat_doctor/domain/entities/chat_list_entity.dart';
import 'package:adot_mobile/features/chat_doctor/domain/repositories/chat_repositiories.dart';
import 'package:dartz/dartz.dart';

class GetChatHistoryUsecase
    extends UseCase<ChatList, GetChatHistoryUsecaseParams> {
  DoctorChatRepository chatRepository;
  GetChatHistoryUsecase(this.chatRepository);

  @override
  Future<Either<Failure, ChatList>> call(GetChatHistoryUsecaseParams params) =>
      chatRepository.getChatHistory(params.pageNumber);
}

class GetChatHistoryUsecaseParams {
  int pageNumber;
  GetChatHistoryUsecaseParams({this.pageNumber = 1});
}
