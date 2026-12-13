import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:dartz/dartz.dart';

abstract class JournalRepository {
  Future<Either<Failure, JournalEntity>> addJournal(
      {required JournalEntity journalEntity});
  Future<Either<Failure, List<JournalEntity>>> getJournal();
  Future<Either<Failure, JournalEntity>> editJournal(
      {required JournalEntity journalEntity});
  Future<Either<Failure, void>> deleteJournal({required String id});
  Future<Either<Failure, List<JournalEntity>>> searchJournal(
      {required String query});
}
