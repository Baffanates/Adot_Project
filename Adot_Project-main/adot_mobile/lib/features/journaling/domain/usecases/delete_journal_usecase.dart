import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/journaling/domain/repositories/journal_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteJournalUsecase extends UseCase<void, DeleteJournalParam> {
  JournalRepository journalRepository;
  DeleteJournalUsecase({required this.journalRepository});
  @override
  Future<Either<Failure, void>> call(DeleteJournalParam params) =>
      journalRepository.deleteJournal(id: params.id);
}

class DeleteJournalParam {
  String id;
  DeleteJournalParam({required this.id});
}
