import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/journaling/data/data%20source/journal_local_data_source.dart';
import 'package:adot_mobile/features/journaling/data/data%20source/journal_remote_data_source.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/domain/repositories/journal_repository.dart';
import 'package:dartz/dartz.dart';

class JournalRepositoryImp implements JournalRepository {
  final JournalRemoteDataSource dataSource;
  final NetworkInfo networkInfo;
  final JournalLocalDataSource localDataSource;

  JournalRepositoryImp(
      {required this.dataSource,
      required this.networkInfo,
      required this.localDataSource});
  @override
  Future<Either<Failure, JournalEntity>> addJournal(
      {required JournalEntity journalEntity}) async {
    try {
      final result = await dataSource.addJournal(entity: journalEntity);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<JournalEntity>>> getJournal() async {
    try {
      if (!await networkInfo.isConnected) {
        return Right(await localDataSource.getJournal());
      } else {
        final result = await dataSource.getJournal();
        for (var journal in result) {
          await localDataSource.addJournal(entity: journal);
        }
        return Right(result);
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, JournalEntity>> editJournal(
      {required JournalEntity journalEntity}) async {
    try {
      final result = await dataSource.editJournal(entity: journalEntity);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteJournal({required String id}) async {
    try {
      final result = await dataSource.deleteJournal(id: id);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<JournalEntity>>> searchJournal(
      {required String query}) async {
    try {
      final result = await dataSource.searchJournal(query: query);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
