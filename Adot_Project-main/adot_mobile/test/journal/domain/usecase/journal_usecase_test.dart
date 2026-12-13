import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/journaling/data/model/journal_model.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/domain/repositories/journal_repository.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/add_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/delete_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/edit_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/get_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/search_journal_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'journal_usecase_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<JournalRepository>(),
])
void main() {
  late AddJournalUsecase addJournalUsecase;
  late ServerFailure failure;
  late DeleteJournalUsecase deleteJournalUsecase;
  late EditJournalUsecase editJournalUsecase;
  late GetJournalUsecase getJournalUsecase;
  late SearchJournalUsecase searchJournalUsecase;

  MockJournalRepository mockJournalRepository = MockJournalRepository();

  setUpAll(() {
    failure = ServerFailure();
    addJournalUsecase =
        AddJournalUsecase(journalRepository: mockJournalRepository);
    deleteJournalUsecase =
        DeleteJournalUsecase(journalRepository: mockJournalRepository);
    editJournalUsecase =
        EditJournalUsecase(journalRepository: mockJournalRepository);
    getJournalUsecase =
        GetJournalUsecase(journalRepository: mockJournalRepository);
    searchJournalUsecase =
        SearchJournalUsecase(journalRepository: mockJournalRepository);
  });
  group('add journal usecae', () {
    JournalEntity journalEntity =
        JournalEntity(title: 'title', content: 'content', id: 'id');
    AddJournalParams addJournalParams = AddJournalParams(
      content: 'content',
      title: 'title',
    );
    test('should return journal', () async {
      when(mockJournalRepository.addJournal(
              journalEntity: anyNamed('journalEntity')))
          .thenAnswer((_) async => Right(journalEntity));
      final result = await addJournalUsecase(addJournalParams);

      expect(result.isRight(), true);
    });
    test('should return exception', () async {
      when(mockJournalRepository.addJournal(
              journalEntity: anyNamed('journalEntity')))
          .thenAnswer((realInvocation) async => Left(failure));

      final result = await addJournalUsecase(addJournalParams);

      expect(result.isLeft(), true);
    });
  });
  group('delete journal usecase', () {
    test('journal should be deleted', () async {
      when(mockJournalRepository.deleteJournal(id: anyNamed('id')))
          .thenAnswer((_) async => Right(true));
      final result = await deleteJournalUsecase(DeleteJournalParam(id: 'id'));

      expect(result.isRight(), true);
    });
    test('journal should throw Exception when deleting journal', () async {
      when(mockJournalRepository.deleteJournal(id: anyNamed('id')))
          .thenAnswer((_) async => Left(failure));
      final result = await deleteJournalUsecase(DeleteJournalParam(id: 'id'));

      expect(result.isLeft(), true);
    });
  });
  group('edit journal usecase', () {
    JournalEntity journalEntity =
        JournalEntity(title: 'title', content: 'content', id: 'id');
    EditJournalParams editJournalParams =
        EditJournalParams(content: 'content', title: 'title', journalId: 'id');
    test('journal should be edited', () async {
      when(mockJournalRepository.editJournal(
              journalEntity: anyNamed('journalEntity')))
          .thenAnswer((_) async => Right(journalEntity));
      final result = await editJournalUsecase(editJournalParams);

      expect(result.isRight(), true);
    });
    test('journal should throw Exception when editing journal', () async {
      when(mockJournalRepository.editJournal(
              journalEntity: anyNamed('journalEntity')))
          .thenAnswer((_) async => Left(failure));
      final result = await editJournalUsecase(editJournalParams);

      expect(result.isLeft(), true);
    });
  });
  group('get journal usecase', () {
    List<JournalEntity> journals = [
      JournalModel(title: 'title', content: 'content', id: 'id')
    ];
    test('journal should be returned', () async {
      when(mockJournalRepository.getJournal())
          .thenAnswer((realInvocation) async => Right(journals));
      final result = await getJournalUsecase(GetJournalParam());

      expect(result.isRight(), true);
    });
    test('journal should throw Exception when getting journal', () async {
      when(mockJournalRepository.getJournal())
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await getJournalUsecase(GetJournalParam());

      expect(result.isLeft(), true);
    });
  });
  group('search journal usecase', () {
    List<JournalEntity> journals = [
      JournalModel(title: 'title', content: 'content', id: 'id')
    ];
    test('journal should be returned', () async {
      when(mockJournalRepository.searchJournal(query: anyNamed('query')))
          .thenAnswer((realInvocation) async => Right(journals));
      final result =
          await searchJournalUsecase(SearchJournalParam(query: 'query'));

      expect(result.isRight(), true);
    });
    test('journal should throw Exception when getting journal', () async {
      when(mockJournalRepository.searchJournal(query: anyNamed('query')))
          .thenAnswer((realInvocation) async => Left(failure));
      final result =
          await searchJournalUsecase(SearchJournalParam(query: 'query'));

      expect(result.isLeft(), true);
    });
  });
}
