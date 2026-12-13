import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/chat_doctor/data/data_source/chat_remote_datasource.dart';
import 'package:adot_mobile/features/chat_doctor/domain/entities/chat_list_entity.dart';
import 'package:adot_mobile/features/chat_doctor/domain/repositories/chat_repositiories.dart';
import 'package:adot_mobile/features/chat_doctor/domain/usecases/send_message_usecase.dart';
import 'package:dartz/dartz.dart';

class DoctorChatRepositoryImpl extends DoctorChatRepository {
  NetworkInfo networkInfo;
  DoctorChatRemoteDatasource remoteDatasource;
  DoctorChatRepositoryImpl(
      {required this.networkInfo, required this.remoteDatasource});

  @override
  Future<Either<Failure, ChatList>> getChatHistory(int pageNumber) async {
    try {
      if (!await networkInfo.isConnected) {
        return Left(NetworkFailure());
      }
      final result = await remoteDatasource.getChatHistory(pageNumber);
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

  // @override
  // Future<Either<Failure, DoctorEntity>> getDoctorDetail() async {
  //   try {
  //     if (!await networkInfo.isConnected) {
  //       return Left(NetworkFailure());
  //     }
  //     final result = await remoteDatasource.getDoctorDetail();
  //     return Right(result);
  //   } on ServerException catch (e) {
  //     return Left(ServerFailure(errorMessage: e.errorMessage));
  //   } catch (e) {
  //     return Left(ServerFailure());
  //   }
  // }
}
