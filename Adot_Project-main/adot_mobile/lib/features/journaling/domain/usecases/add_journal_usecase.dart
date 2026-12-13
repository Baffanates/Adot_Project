import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/domain/repositories/journal_repository.dart';
import 'package:dartz/dartz.dart';

class AddJournalUsecase extends UseCase<JournalEntity, AddJournalParams> {
  JournalRepository journalRepository;
  AddJournalUsecase({required this.journalRepository});

  @override
  Future<Either<Failure, JournalEntity>> call(AddJournalParams params) =>
      journalRepository.addJournal(
        journalEntity: JournalEntity(
          title: params.title,
          content: params.content,
          voice: params.voice,
          image: params.image,
        ),
      );
}

class AddJournalParams {
// final String? id;
  final String title;
  final String content;
  final String? voice;
  final List<String>? image;
  // final String? voiceUrl;
  // final String? imageUrl;
  // final String? userId;

  const AddJournalParams({
    // this.id,
    required this.title,
    required this.content,
    this.voice,
    this.image,
    // this.voiceUrl,
    // this.imageUrl,
    // this.userId,
  });
}
