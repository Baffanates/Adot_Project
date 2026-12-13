import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/kick_counter/data/data_source/kick_counter_remote_datasource.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'kick_counter_remote_data_source_test.mocks.dart';

// Generate a MockClient using the Mockito package.
// Create new instances of this class in each test.

@GenerateNiceMocks([MockSpec<http.Client>()])
void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockClient client;
  late KickCounterRemoteDataSource remoteDataSource;

  // UserSimplePrefernce.init();
  SharedPreferences.setMockInitialValues({
    'token': 'token',
    "userId": "userId",
  });
  UserSimplePrefernce.init();

  setUpAll(() {
    client = MockClient();
    remoteDataSource = KickCounterRemoteDataSourceImplementation(client);
  });
  group('get kick counter', () {
    test('should return kick counter', () async {
      when(client.get(Uri.parse(getListKickUrl), headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('''
                {
                    "statusCode": "200",
                    "message": "Kick found",
                    "data": [{
                        "_id": "652664a093ae8027781ba537",
                        "count": 16,
                        "date": "2023-10-03T07:24:30.301Z",
                        "userId": "651bc106ce4f9ab103397cb3",
                        "createdAt": "2023-10-11T08:58:25.842Z",
                        "updatedAt": "2023-10-11T08:58:25.842Z"
                    }]
                }
              ''', 200));
      final response = await remoteDataSource.getKickListData();
      expect(response, isA<List<KickEntity>>());
    });

    test('should throw exception', () async {
      when(client.get(Uri.parse(getListKickUrl), headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('''
                {
                    "statusCode": "400",
                    "message": "Bad request"
                }
              ''', 400));
      expect(() async => await remoteDataSource.getKickListData(),
          throwsA(isA<Exception>()));
    });
  });
  group("post kick counter", () {
    test('should post a kick', () async {
      when(client.post(Uri.parse(createKickUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response('''
        
        {
                    "statusCode": "200",
                    "message": "Kick found",
                    "data": {
                        "_id": "652664a093ae8027781ba537",
                        "count": 16,
                        "date": "2023-10-03T07:24:30.301Z",
                        "userId": "651bc106ce4f9ab103397cb3",
                        "createdAt": "2023-10-11T08:58:25.842Z",
                        "updatedAt": "2023-10-11T08:58:25.842Z"
                    }
                    }
''', 200));

      final response = await remoteDataSource.addKickData(
          entity: KickEntity(
        count: 10,
      ));
      expect(response, isA<KickEntity>());
    });
    test("should throw exception", () {
      when(client.post(Uri.parse(createKickUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response('''
                {
                    "statusCode": "400",
                    "message": "Bad request"
                }
              ''', 400));
      expect(
          () async =>
              await remoteDataSource.addKickData(entity: KickEntity(count: 10)),
          throwsA(isA<Exception>()));
    });
  });
  group('update kick', () {
    test('should update the kick', () async {
      when(client.put(Uri.parse(updateKickUrl + "id"),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer(
              (realInvocation) async => http.Response(''' {"statusCode": "200",
                    "message": "Kick found",
                    "data": {
                        "_id": "652664a093ae8027781ba537",
                        "count": 16,
                        "date": "2023-10-03T07:24:30.301Z",
                        "userId": "651bc106ce4f9ab103397cb3",
                        "createdAt": "2023-10-11T08:58:25.842Z",
                        "updatedAt": "2023-10-11T08:58:25.842Z"
                    }
                    }''', 200));
      final response = await remoteDataSource.updateKickData(
          entity: KickEntity(count: 10, id: 'id'));
      expect(response, isA<KickEntity>());
    });
    test('should throw exception', () async {
      when(client.put(Uri.parse(updateKickUrl + "id"),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((realInvocation) async => http.Response(''' {
                    "statusCode": "400",
                    "message": "Bad request"
                }''', 400));

      expect(
          () async => await remoteDataSource.updateKickData(
              entity: KickEntity(count: 10, id: "id")),
          throwsA(isA<Exception>()));
    });
  });
  group('delete kick', () {
    test('should delete kick', () async {
      when(client.delete(
        Uri.parse('${deleteKickUrl}id'),
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response('', 200));
      expect(() async => await remoteDataSource.deleteKickData(id: 'id'),
          isA<void>());
    });
    test('should throw exception', () {
      when(client.delete(Uri.parse('${deleteKickUrl}id'),
              headers: anyNamed("headers")))
          .thenAnswer((_) async => http.Response(''' {
                    "statusCode": "400",
                    "message": "Bad request"
                }''', 400));
      expect(() async => await remoteDataSource.deleteKickData(id: 'id'),
          throwsA(isA<Exception>()));
    });
  });
}
