import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/domain/repositories/journal_repository.dart';
import 'package:dartz/dartz.dart';

class GetJournalUsecase extends UseCase<List<JournalEntity>, GetJournalParam> {
  JournalRepository journalRepository;
  GetJournalUsecase({required this.journalRepository});
  @override
  Future<Either<Failure, List<JournalEntity>>> call(GetJournalParam params) =>
      journalRepository.getJournal();
}

class GetJournalParam {}
