import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/contraction_timer/data/data_sources/contraction_timer_remote_data_source.dart';
import 'package:adot_doctor/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:adot_doctor/features/contraction_timer/domain/repositories/contraction_timer_repository.dart';
import 'package:adot_doctor/features/contraction_timer/domain/usecases/get_contraction_timers_usecase.dart';
import 'package:dartz/dartz.dart';

class ContractionTimerRepositoryImpl implements ContractionTimerRepository {
  ContractionTimerRemoteDataSource contractionTimerRemoteDataSource;
  NetworkInfo networkInfo;
  ContractionTimerRepositoryImpl({
    required this.contractionTimerRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ContractionSessionModel>>> getContractionTimers(
      ContractionParams params) async {
    try {
      if (await networkInfo.isConnected) {
        final remoteResponse =
            await contractionTimerRemoteDataSource.getContractionTimers(params);
        return Right(remoteResponse);
      } else {
        return Left(NetworkFailure());
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }
}
