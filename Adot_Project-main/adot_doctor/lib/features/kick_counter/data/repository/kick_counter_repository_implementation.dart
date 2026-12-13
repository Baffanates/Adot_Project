import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/kick_counter/data/data_sources/kick_counter_remote_data_source.dart';
import 'package:adot_doctor/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_doctor/features/kick_counter/domain/repository/kick_counter_repository.dart';
import 'package:adot_doctor/features/kick_counter/domain/usecase/get_kick_list_usecase.dart';
import 'package:dartz/dartz.dart';

class KickCounterRepositoryImplementation implements KickCounterRepository {
  KickCounterRemoteDataSource _remoteData;
  NetworkInfo networkInfo;

  KickCounterRepositoryImplementation(this._remoteData, this.networkInfo);

  @override
  Future<Either<Failure, List<KickEntity>>> getKickList(GetKickListParam params) async {
    try {
      if (await networkInfo.isConnected) {
        final result = await _remoteData.getKickListData(params);
        return Right(result);
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
