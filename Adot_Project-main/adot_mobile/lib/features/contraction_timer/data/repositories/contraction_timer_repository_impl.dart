
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/contraction_timer/data/data_sources/contraction_timer_local_data_source.dart';
import 'package:adot_mobile/features/contraction_timer/data/data_sources/contraction_timer_remote_data_source.dart';
import 'package:adot_mobile/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:adot_mobile/features/contraction_timer/domain/repositories/contraction_timer_repository.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/save_contraction_timer_usecase.dart';
import 'package:dartz/dartz.dart';

class ContractionTimerRepositoryImpl implements ContractionTimerRepository {
  ContractionTimerRemoteDataSource contractionTimerRemoteDataSource;
  ContractionTimerLocalDataSource contractionTimerLocalDataSource;
  NetworkInfo networkInfo;
  ContractionTimerRepositoryImpl({
    required this.contractionTimerRemoteDataSource,
    required this.contractionTimerLocalDataSource,
    required this.networkInfo,
  });
  @override
  Future<Either<Failure, void>> saveContractionTimer(
      ContractionTimerParams contractionTimerParams) async {
    try {
      await contractionTimerRemoteDataSource
          .saveContractionTimer(contractionTimerParams);
      final remoteResponse =
          await contractionTimerRemoteDataSource.getContractionTimers();
      await contractionTimerLocalDataSource.saveContractionTimers(
          contractionSessions: remoteResponse);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<ContractionSessionModel>>>
      getContractionTimers() async {
    try {
      if (await networkInfo.isConnected) {
        final remoteResponse =
            await contractionTimerRemoteDataSource.getContractionTimers();
        await contractionTimerLocalDataSource.saveContractionTimers(
            contractionSessions: remoteResponse);
        return Right(remoteResponse);
      } else {
        final localResponse =
            await contractionTimerLocalDataSource.getContractionTimers();
        return Right(localResponse);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
