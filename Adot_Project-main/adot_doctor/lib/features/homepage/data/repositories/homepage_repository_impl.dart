import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/homepage/data/data_sources/homepage_remote_data_source.dart';
import 'package:adot_doctor/features/homepage/data/models/homepage_model.dart';
import 'package:adot_doctor/features/homepage/domain/repositories/homepage_repository.dart';
import 'package:adot_doctor/features/homepage/domain/usecases/get_homepage_info_usecase.dart';
import 'package:dartz/dartz.dart';

class HomepageRepositoryImpl implements HomepageRepository {
  HomePageRemoteDataSource homePageRemoteDataSource;
  NetworkInfo networkInfo;
  HomepageRepositoryImpl({
    required this.homePageRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, HomepageModel>> getHomePageInfo(
      HomePageParams params) async {
    try {
      if (await networkInfo.isConnected) {
        final remoteResponse =
            await homePageRemoteDataSource.getHomePageInfo(params);
        return Right(remoteResponse);
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
