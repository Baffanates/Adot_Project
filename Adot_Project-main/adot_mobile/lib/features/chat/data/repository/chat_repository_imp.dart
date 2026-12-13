import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/chat/data/data_source/remote_data_source.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_entity.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_response.dart';
import 'package:adot_mobile/features/chat/domain/repository/chat_repository.dart';
import 'package:dartz/dartz.dart';

class ChatRepositoryImplementation implements ChatRepository {
  ChatRemoteDataSource chatDataSource;
  ChatRepositoryImplementation({required this.chatDataSource});
  @override
  Future<Either<Failure, ChatResponse>> getAiResponse(
      {required ChatBody chatBody}) async {
    try {
      final result = await chatDataSource.getAiChat(
          userQestion: chatBody.userQuestion,
          chatHistoryObj: chatBody.chatHistory);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
