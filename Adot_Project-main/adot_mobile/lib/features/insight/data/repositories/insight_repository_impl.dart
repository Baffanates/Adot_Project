import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/insight/data/data_sources/insight_remote_data_source.dart';
import 'package:adot_mobile/features/insight/data/models/category_model.dart';
import 'package:adot_mobile/features/insight/data/models/insight_model.dart';
import 'package:adot_mobile/features/insight/data/models/topic_model.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/domain/entities/topic_entity.dart';
import 'package:adot_mobile/features/insight/domain/repositories/insight_repository.dart';
import 'package:adot_mobile/features/insight/domain/usecases/active_channels_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_insights_by_topic_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:dartz/dartz.dart';

class InsightRepositoryImpl implements InsightRepository {
  NetworkInfo networkInfo;
  InsightRemoteDataSource insightRemoteDataSource;
  InsightRepositoryImpl({
    required this.insightRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<TopicModel>>> getRecentActiveChannels(
      {required ActiveChannelsParams activeChannelsParams}) async {
    try {
      final response = await insightRemoteDataSource.getRecentActiveChannels(
        activeChannelsParams: activeChannelsParams,
      );
      return Right(response);
    } on ServerException catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<CategoryModel>>> getAllCategories() async {
    try {
      final response = await insightRemoteDataSource.getAllCategories();
      return Right(response);
    } on ServerException catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, TopicEntity>> getInsightsByTopic({
    required InsightParms insightParms,
  }) async {
    try {
      final response = await insightRemoteDataSource.getInsightsByTopic(
        insightParms: insightParms,
      );
      return Right(response);
    } on ServerException catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, InsightModel>> getSingleInsight({
    required SingleInsightParams insightParms,
  }) async {
    try {
      final response = await insightRemoteDataSource.getSingleInsight(
        insightParms: insightParms,
      );
      return Right(response);
    } on ServerException catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<InsightEntity>>> getTodaysInsights() async {
    try {
      final response = await insightRemoteDataSource.getTodaysInsights();
      return Right(response);
    } on ServerException catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<InsightModel>>> getSavedInsights() async {
    try {
      final response = await insightRemoteDataSource.getSavedInsights();
      return Right(response);
    } on ServerException catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<InsightEntity>>> getSearchedInsights(
      SearchParams params) async {
    try {
      final response =
          await insightRemoteDataSource.getSearchedInsights(params);
      return Right(response);
    } on ServerException catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> saveInsight(
      {required SingleInsightParams insightParms}) async {
    try {
      final response = await insightRemoteDataSource.saveInsight(
        insightParms: insightParms,
      );

      return Right(response);
    } on ServerException catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> markAsRead(
      {required SingleInsightParams insightParms}) async {
    try {
      final response = await insightRemoteDataSource.markAsRead(
        insightParms: insightParms,
      );
      return Right(response);
    } on ServerException catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure(errorMessage: e.errorMessage));
    } catch (e) {
      print("Repo Error: $e");
      return Left(ServerFailure());
    }
  }
}
