import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/dashboard/data/data_sources/dashboard_local_data_source.dart';
import 'package:adot_mobile/features/dashboard/data/data_sources/dashboard_remote_data_source.dart';
import 'package:adot_mobile/features/dashboard/data/models/pregnancy_data_model.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';

import 'package:adot_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:dartz/dartz.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  DashboardRemoteDataSource dashboardRemoteDataSource;
  DashboardLocalDataSource dashboardLocalDataSource;
  NetworkInfo networkInfo;
  DashboardRepositoryImpl(
      {required this.dashboardRemoteDataSource,
      required this.networkInfo,
      required this.dashboardLocalDataSource});
  @override
  Future<Either<Failure, PregnancyDataModel>> getPregnancyData() async {
    try {
      if (await networkInfo.isConnected) {
        final response = await dashboardRemoteDataSource.getPregnancyData();
        await dashboardLocalDataSource.cachePregnancyData(response);
        return Right(response);
      } else {
        final response =
            await dashboardLocalDataSource.getCachedPregnancyData();
        return Right(response);
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, DidYouKnowEntity>> getDidYouKnowInfo() async {
    try {
      final response = await dashboardRemoteDataSource.getDidYouKnow();
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, DidYouKnowEntity>> getDidYouKnowInfoByDay(
      {required int day}) async {
    try {
      final response = await dashboardRemoteDataSource.getDidYouKnowByDay(day);
      return Right(response);
    } on ServerException catch (e) {
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
