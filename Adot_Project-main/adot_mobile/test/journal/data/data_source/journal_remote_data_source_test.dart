import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/journaling/data/data%20source/journal_remote_data_source.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../../../authentication/data/data_sources/authentication_remote_data_source_test.mocks.dart';

@GenerateNiceMocks([MockSpec<http.Client>()])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockClient mockClient;
  late JournalRemoteDataSource remoteDataSource;

  // UserSimplePrefernce.init();
  SharedPreferences.setMockInitialValues({
    'token': 'token',
    "userId": "userId",
  });
  UserSimplePrefernce.init();

  setUpAll(() {
    mockClient = MockClient();
    remoteDataSource = JournalRemoteDataSourceImp(mockClient);
  });

  group('add journal to the server', () {
    test('addJournal success', () async {
      // Mock response data
      final responseData = {
        'data': {
          'id': 1,
          'title': 'Test Journal',
          'content': 'Test Content',
          // Add any other fields based on your JournalEntity and JournalModel
        }
      };

      // Mock successful response
      when(mockClient.send(any)).thenAnswer((_) async {
        return http.StreamedResponse(
            Stream.fromIterable([utf8.encode(json.encode(responseData))]), 200);
      });

      // Create a sample JournalEntity
      final entity = JournalEntity(
        title: 'Test Journal',
        content: 'Test Content',
        // Add any other fields based on your JournalEntity
      );

      // Call the method and await the result
      final result = await remoteDataSource.addJournal(entity: entity);

      // Verify that the HTTP client was called with the correct parameters
      verify(mockClient.send(any)).called(1);

      // Verify that the result matches the expected JournalEntity
      expect(result.title, responseData['data']?['title']);
      expect(result.content, responseData['data']?['content']);
      // Add additional assertions based on your JournalEntity and JournalModel
    });

    test('addJournal failure', () async {
      // Mock error response
      when(mockClient.send(any)).thenAnswer((_) async {
        throw http.ClientException('Server error'); // Simulate a server error
      });

      // Create a sample JournalEntity
      final entity = JournalEntity(
        title: 'Test Journal',
        content: 'Test Content',
        // Add any other fields based on your JournalEntity
      );

      // Call the method and expect an exception
      expect(
          () => remoteDataSource.addJournal(entity: entity), throwsException);
    });
  });

  group('get journal from the server', () {
    test('should get journal', () async {
      final responseData = {
        'statusCode': 200,
        'data': [
          {'id': 1, 'title': 'Journal 1', 'content': 'Content 1'},
          {'id': 2, 'title': 'Journal 2', 'content': 'Content 2'}
        ]
      };
      when(mockClient.get(Uri.parse(getJournalUrl),
              headers: anyNamed('headers')))
          .thenAnswer(
              (_) async => http.Response(json.encode(responseData), 200));
      final response = await remoteDataSource.getJournal();
      expect(response.length, 2);
      expect(response[0].title, 'Journal 1');
      expect(response[0].content, 'Content 1');
      expect(response[1].title, 'Journal 2');
    });
    test('should throw an exception', () async {
      when(mockClient.get(Uri.parse(getJournalUrl),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response('''
                {
                    "statusCode": "400",
                    "message": "Bad request"
                }
              ''', 400));
      // final response = await remoteDataSource.getJournal();
      expect(() async => await remoteDataSource.getJournal(),
          throwsA(isA<Exception>()));
    });
  });
  group('update journal', () {
    test('update journal success', () async {
      // Mock response data
      final responseData = {
        'data': {
          'id': 1,
          'title': 'Test Journal',
          'content': 'Test Content',
          // Add any other fields based on your JournalEntity and JournalModel
        }
      };

      // Mock successful response
      when(mockClient.send(any)).thenAnswer((_) async {
        return http.StreamedResponse(
            Stream.fromIterable([utf8.encode(json.encode(responseData))]), 200);
      });

      // Create a sample JournalEntity
      final entity = JournalEntity(
        title: 'Test Journal',
        content: 'Test Content',
        // Add any other fields based on your JournalEntity
      );

      // Call the method and await the result
      final result = await remoteDataSource.editJournal(entity: entity);

      // Verify that the HTTP client was called with the correct parameters
      // verify(mockClient.send(any)).called(1);

      // Verify that the result matches the expected JournalEntity
      expect(result.title, responseData['data']?['title']);
      expect(result.content, responseData['data']?['content']);
      // Add additional assertions based on your JournalEntity and JournalModel
    });

    test('updateJournal failure', () async {
      // Mock error response
      when(mockClient.send(any)).thenAnswer((_) async {
        throw http.ClientException('Server error'); // Simulate a server error
      });

      // Create a sample JournalEntity
      final entity = JournalEntity(
        title: 'Test Journal',
        content: 'Test Content',
        // Add any other fields based on your JournalEntity
      );

      // Call the method and expect an exception
      expect(
          () => remoteDataSource.editJournal(entity: entity), throwsException);
    });
  });
  group('delete journal from the server', () {
    test('should delete journal', () async {
      when(mockClient.get(Uri.parse(deleteJournalUrl),
              headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 200));

      expect(() async => await remoteDataSource.deleteJournal(id: 'id'),
          isA<void>());
    });
    test('should throw an exception', () async {
      when(mockClient.get(Uri.parse(deleteJournalUrl),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response('''
                {
                    "statusCode": "400",
                    "message": "Bad request"
                }
              ''', 400));
      // final response = await remoteDataSource.getJournal();
      expect(() async => await remoteDataSource.deleteJournal(id: 'id'),
          throwsA(isA<Exception>()));
    });
  });

  group('search journal from the server', () {
    String query = 'query';
    test('should search and return journal', () async {
      final responseData = {
        'statusCode': 200,
        'data': [
          {'id': 1, 'title': 'Journal 1', 'content': 'Content 1'},
          {'id': 2, 'title': 'Journal 2', 'content': 'Content 2'}
        ]
      };

      when(mockClient.post(Uri.parse('$searchJournalUrl$query'),
              headers: anyNamed('headers')))
          .thenAnswer(
              (_) async => http.Response(json.encode(responseData), 200));
      final response = await remoteDataSource.searchJournal(query: 'query');
      expect(response.length, 2);
      expect(response[0].title, 'Journal 1');
      expect(response[0].content, 'Content 1');
      expect(response[1].title, 'Journal 2');
    });
    test('should throw an exception', () async {
      when(mockClient.post(Uri.parse('$searchJournalUrl$query'),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response('''
                {
                    "statusCode": "400",
                    "message": "Bad request"
                }
              ''', 400));
      // final response = await remoteDataSource.getJournal();
      expect(() async => await remoteDataSource.searchJournal(query: 'query'),
          throwsA(isA<Exception>()));
    });
  });
}
