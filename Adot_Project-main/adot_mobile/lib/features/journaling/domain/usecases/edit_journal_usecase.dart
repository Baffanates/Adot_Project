import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/domain/repositories/journal_repository.dart';
import 'package:dartz/dartz.dart';

class EditJournalUsecase extends UseCase<JournalEntity, EditJournalParams> {
  JournalRepository journalRepository;
  EditJournalUsecase({required this.journalRepository});
  @override
  Future<Either<Failure, JournalEntity>> call(EditJournalParams params) =>
      journalRepository.editJournal(
          journalEntity: JournalEntity(
              id: params.journalId,
              title: params.title,
              content: params.content,
              image: params.image,
              imageArray: params.imageArray));
}

class EditJournalParams {
  final String title;
  final String content;
  final List<String>? imageArray;
  final List<String>? image;
  final String? voice;
  final String journalId;

  EditJournalParams(
      {required this.title,
      required this.content,
      this.imageArray,
      this.image,
      required this.journalId,
      this.voice});
}
