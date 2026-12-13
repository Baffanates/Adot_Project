import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/domain/repositories/journal_repository.dart';
import 'package:dartz/dartz.dart';

class SearchJournalUsecase
    extends UseCase<List<JournalEntity>, SearchJournalParam> {
  JournalRepository journalRepository;
  SearchJournalUsecase({required this.journalRepository});
  @override
  Future<Either<Failure, List<JournalEntity>>> call(
          SearchJournalParam params) =>
      journalRepository.searchJournal(query: params.query);
}

class SearchJournalParam {
  final String query;

  SearchJournalParam({required this.query});
}
