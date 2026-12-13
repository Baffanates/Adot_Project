import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/journaling/data/data%20source/journal_local_data_source.dart';
import 'package:adot_mobile/features/journaling/data/data%20source/journal_remote_data_source.dart';
import 'package:adot_mobile/features/journaling/data/model/journal_model.dart';
import 'package:adot_mobile/features/journaling/data/repository/journal_repository.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/domain/repositories/journal_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'journal_repository_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<JournalRemoteDataSource>(),
  MockSpec<NetworkInfoImpl>(),
  MockSpec<JournalLocalDataSource>()
])
void main() {
  late MockJournalRemoteDataSource mockJournalRemoteDataSource;
  late MockNetworkInfoImpl mockNetworkInfo;
  late MockJournalLocalDataSource mockJournalLocalDataSource;
  late JournalRepository journalRepository;

  setUpAll(() {
    mockJournalRemoteDataSource = MockJournalRemoteDataSource();
    mockNetworkInfo = MockNetworkInfoImpl();
    mockJournalLocalDataSource = MockJournalLocalDataSource();
    journalRepository = JournalRepositoryImp(
        dataSource: mockJournalRemoteDataSource,
        networkInfo: mockNetworkInfo,
        localDataSource: mockJournalLocalDataSource);
  });
  group('add journal', () {
    JournalEntity journalEntity =
        JournalModel(title: 'title', content: 'description');
    test('should return journal entity when successful', () async {
      when(mockJournalRemoteDataSource.addJournal(entity: journalEntity))
          .thenAnswer((_) async => journalEntity);
      final result =
          await journalRepository.addJournal(journalEntity: journalEntity);
      expect(result.isRight(), true);
    });
    test('should return failure when unsuccessful', () async {
      when(mockJournalRemoteDataSource.addJournal(entity: journalEntity))
          .thenThrow(Exception());
      final result =
          await journalRepository.addJournal(journalEntity: journalEntity);
      expect(result.isLeft(), true);
    });
  });
  group('update journal', () {
    JournalEntity journalEntity =
        JournalModel(title: 'title', content: 'description');
    test('should return journal entity when successful', () async {
      when(mockJournalRemoteDataSource.editJournal(entity: journalEntity))
          .thenAnswer((_) async => journalEntity);
      final result =
          await journalRepository.editJournal(journalEntity: journalEntity);
      expect(result.isRight(), true);
    });
    test('should return failure when unsuccessful', () async {
      when(mockJournalRemoteDataSource.editJournal(entity: journalEntity))
          .thenThrow(Exception());
      final result =
          await journalRepository.editJournal(journalEntity: journalEntity);
      expect(result.isLeft(), true);
    });
  });
  group('delete journal', () {
    test('should return void when successful', () async {
      when(mockJournalRemoteDataSource.deleteJournal(id: 'id'))
          .thenAnswer((_) async => null);
      final result = await journalRepository.deleteJournal(id: 'id');
      expect(result.isRight(), true);
    });
    test('should return failure', () async {
      when(mockJournalRemoteDataSource.deleteJournal(id: 'id'))
          .thenThrow(Exception());
      final result = await journalRepository.deleteJournal(id: 'id');
      expect(result.isLeft(), true);
    });
  });
  group('search journal', () {
    List<JournalEntity> journalList = [
      JournalModel(title: 'title', content: 'description')
    ];
    test('should return journal list when successful', () async {
      when(mockJournalRemoteDataSource.searchJournal(query: 'title'))
          .thenAnswer((_) async => journalList);
      final result = await journalRepository.searchJournal(query: 'title');
      expect(result.isRight(), true);
    });
    test('should return failure', () async {
      when(mockJournalRemoteDataSource.searchJournal(query: 'title'))
          .thenThrow(Exception());
      final result = await journalRepository.searchJournal(query: 'title');
      expect(result.isLeft(), true);
    });
  });

  group('get journal from remote', () {
    List<JournalEntity> journalList = [
      JournalModel(title: 'title', content: 'description')
    ];

    test('should return journal list when successful', () async {
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockJournalRemoteDataSource.getJournal())
          .thenAnswer((realInvocation) async => journalList);
      final result = await journalRepository.getJournal();
      expect(result.isRight(), true);
    });
    test('should throw exception', () async {
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockJournalRemoteDataSource.getJournal()).thenThrow(Exception());
      final result = await journalRepository.getJournal();
      expect(result.isLeft(), true);
    });
  });
  group('get journal from local ', () {
    List<JournalEntity> journalList = [
      JournalModel(title: 'title', content: 'description')
    ];

    test('should return list of journal when successful', () async {
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      when(mockJournalLocalDataSource.getJournal())
          .thenAnswer((realInvocation) async => journalList);
      final result = await journalRepository.getJournal();
      expect(result.isRight(), true);
    });
    test('should throw exception', () async {
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      when(mockJournalLocalDataSource.getJournal()).thenThrow(Exception());
      final result = await journalRepository.getJournal();
      expect(result.isLeft(), true);
    });
  });
}
