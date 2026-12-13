import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/kick_counter/data/data_source/kick_counter_local_datasource.dart';
import 'package:adot_mobile/features/kick_counter/data/data_source/kick_counter_remote_datasource.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_mobile/features/kick_counter/domain/repository/kick_counter_repository.dart';
import 'package:dartz/dartz.dart';

class KickCounterRepositoryImplementation implements KickCounterRepository {
  KickCounterRemoteDataSource _remoteData;
  KickCounterLocalDataSource _localData;
  NetworkInfo networkInfo;

  KickCounterRepositoryImplementation(
      this._remoteData, this._localData, this.networkInfo);

  @override
  Future<Either<Failure, KickEntity>> addKick(
      {required KickEntity entity}) async {
    try {
      final result = await _remoteData.addKickData(entity: entity);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteKick({required String id}) async {
    try {
      final result = await _remoteData.deleteKickData(id: id);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<KickEntity>>> getKickList() async {
    try {
      if (!await networkInfo.isConnected) {
        final cachedKick = await _localData.getKickListData();
        if (cachedKick != null) {
          return Right(cachedKick);
        } else {
          return Left(ServerFailure());
        }
      } else {
        final result = await _remoteData.getKickListData();
        for (var kick in result) {
          await _localData.addKickData(entity: kick);
        }

        return Right(result);
      }
    } catch (e) {
      print(e.toString());
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, KickEntity>> updateKick(
      {required KickEntity entity}) async {
    try {
      final result = await _remoteData.updateKickData(entity: entity);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
