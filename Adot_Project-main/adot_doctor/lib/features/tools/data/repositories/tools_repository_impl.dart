import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/network/network.dart';
import 'package:adot_doctor/features/tools/data/data_sources/tools_remote_data_source.dart';
import 'package:adot_doctor/features/tools/domain/entities/due_date_calculator_entity.dart';
import 'package:adot_doctor/features/tools/domain/entities/reference_entity.dart';
import 'package:adot_doctor/features/tools/domain/repositories/tools_repository.dart';
import 'package:adot_doctor/features/tools/domain/usecases/get_due_date_usecase.dart';
import 'package:dartz/dartz.dart';

class ToolsRepositoryImpl implements ToolsRepository {
  ToolsRemoteDataSource dueDateCalculatorRemoteDataSource;
  NetworkInfo networkInfo;
  ToolsRepositoryImpl({
    required this.dueDateCalculatorRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, DueDateCalculatorEntity>> getDueDate(
      DueDateParams params) async {
    try {
      if (await networkInfo.isConnected) {
        final remoteResponse =
            await dueDateCalculatorRemoteDataSource.getDueDate(params);
        return Right(remoteResponse);
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<ReferenceEntity>>> getReferences()async {
    try {
      if (await networkInfo.isConnected) {
        final remoteResponse =
            await dueDateCalculatorRemoteDataSource.getRefrences();
        return Right(remoteResponse);
      } else {
        return Left(ServerFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
