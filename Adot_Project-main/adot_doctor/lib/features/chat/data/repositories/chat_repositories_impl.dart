import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/chat/data/data_source/chat_remote_datasource.dart';
import 'package:adot_doctor/features/chat/domain/entities/chat_list_entity.dart';
import 'package:adot_doctor/features/chat/domain/entities/chat_user_entity.dart';
import 'package:adot_doctor/features/chat/domain/repositories/chat_repositiories.dart';
import 'package:adot_doctor/features/chat/domain/usecases/send_message_usecase.dart';
import 'package:dartz/dartz.dart';

class ChatRepositoryImpl extends ChatRepository {
  NetworkInfo networkInfo;
  ChatRemoteDatasource remoteDatasource;
  ChatRepositoryImpl(
      {required this.networkInfo, required this.remoteDatasource});

  @override
  Future<Either<Failure, List<ChatUser>>> getChatUsers() async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await remoteDatasource.getChatUsers();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<ChatList>>> getChatHistory(
      String chatId, int pageNumber) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await remoteDatasource.getChatHistory(chatId, pageNumber);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> sendMessage(
      SendMessageParams sendParams) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await remoteDatasource.sendMessage(sendParams);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
