import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/vitals/data/data_sources/remote_datasource/Vital_remote_datasource.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'vitals_remote_data_source_test.mocks.dart';

@GenerateNiceMocks([MockSpec<http.Client>()])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockClient client;
  late VitalRemoteDatasource remoteDataSource;
  String weightEntityString = ''' {
                    "statusCode": "200",
                    "message": "weight found",
                    "data": {
                        "_id": "652664a093ae8027781ba537",
                        "value": 100,
                        "_v": 0,
                        "unit": "unit",
                        "systolic":100,
                        "diastolic":120,
                        "date": "2023-10-03T07:24:30.301Z",
                        "userId": "651bc106ce4f9ab103397cb3",
                        "createdAt": "2023-10-11T08:58:25.842Z",
                        "updatedAt": "2023-10-11T08:58:25.842Z"
                    }
                }''';
  String exceptionString = '''
                {
                    "statusCode": "400",
                    "message": "Bad request"
                }
              ''';
  final WeightEntity weightEntity =
      WeightEntity(unit: 'kg', value: 16, createdAt: DateTime.now(), id: 'id');
  SharedPreferences.setMockInitialValues({
    'token': 'token',
    "userId": "userId",
  });
  UserSimplePrefernce.init();

  setUp(() {
    client = MockClient();
    remoteDataSource = VitalRemoteDatasourceImpl(client: client);
  });
  //add
  group('add weight test', () {
    test('should return success when the response code is 200', () async {
      when(client.post(Uri.parse(addWeightUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(weightEntityString, 200));
      final response = await remoteDataSource.addWeight(weightEntity);

      expect(response, isA<WeightEntity>());
    });
    test('should return excepion when the response code is not 200', () async {
      when(client.post(Uri.parse(addWeightUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(exceptionString, 400));

      expect(() async => await remoteDataSource.addWeight(weightEntity),
          throwsA(isA<Exception>()));
    });
  });
//blood pressure add
  group('add blood pressure test', () {
    test('should return success when the response code is 200', () async {
      when(client.post(Uri.parse(addBloodPressureUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(weightEntityString, 200));
      final response = await remoteDataSource.addBloodPressureLevel(
          BloodPressureEntity(
              unit: 'unit',
              createdAt: DateTime.now(),
              systolic: 120,
              diastolic: 140));

      expect(response, isA<BloodPressureEntity>());
    });
    test('should return excepion when the response code is not 200', () async {
      when(client.post(Uri.parse(addBloodPressureUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(exceptionString, 400));

      expect(
          () async => await remoteDataSource.addBloodPressureLevel(
              BloodPressureEntity(
                  unit: 'unit',
                  createdAt: DateTime.now(),
                  systolic: 120,
                  diastolic: 140)),
          throwsA(isA<Exception>()));
    });
  });

  //add sugar level
  group('add sugar level test', () {
    test('should return success when the response code is 200', () async {
      when(client.post(Uri.parse(addSugarLevelUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(weightEntityString, 200));
      final response = await remoteDataSource.addSugarLevel(SugarLevelEntity(
          unit: 'unit', createdAt: DateTime.now(), value: 140));

      expect(response, isA<SugarLevelEntity>());
    });
    test('should return excepion when the response code is not 200', () async {
      when(client.post(Uri.parse(addSugarLevelUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(exceptionString, 400));

      expect(
          () async => await remoteDataSource.addSugarLevel(SugarLevelEntity(
              unit: 'unit', createdAt: DateTime.now(), value: 140)),
          throwsA(isA<Exception>()));
    });
  });

  // edit weight
  group('edit weight test', () {
    String id = 'id';
    test('should return success when the response code is 200', () async {
      when(client.put(Uri.parse('$editWeightUrl$id'),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(weightEntityString, 200));
      final response = await remoteDataSource.editWeight(weightEntity);

      expect(response, isA<WeightEntity>());
    });
    test('should return excepion when the response code is not 200', () async {
      when(client.put(Uri.parse('$editWeightUrl$id'),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(exceptionString, 400));

      expect(() async => await remoteDataSource.editWeight(weightEntity),
          throwsA(isA<Exception>()));
    });
  });

  //edit blood pressure
  group('edit blood pressure test', () {
    String id = 'id';
    test('should return success when the response code is 200', () async {
      when(client.put(Uri.parse('$editBloodPressureUrl$id'),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(weightEntityString, 200));
      final response = await remoteDataSource.editBloodPressureLevel(
          BloodPressureEntity(
              id: 'id',
              unit: 'unit',
              createdAt: DateTime.now(),
              systolic: 100,
              diastolic: 100));

      expect(response, isA<BloodPressureEntity>());
    });
    test('should return excepion when the response code is not 200', () async {
      when(client.put(Uri.parse('$editBloodPressureUrl/$id'),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(exceptionString, 400));

      expect(
          () async => await remoteDataSource.editBloodPressureLevel(
              BloodPressureEntity(
                  unit: 'unit',
                  createdAt: DateTime.now(),
                  systolic: 100,
                  diastolic: 100)),
          throwsA(isA<Exception>()));
    });
  });

  //edit sugar level
  group('edit sugar test', () {
    String id = 'id';
    test('should return success when the response code is 200', () async {
      when(client.put(Uri.parse('$editSugarLevelUrl$id'),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(weightEntityString, 200));
      final response = await remoteDataSource.editSugarLevel(SugarLevelEntity(
          id: 'id', unit: 'unit', createdAt: DateTime.now(), value: 140));

      expect(response, isA<SugarLevelEntity>());
    });
    test('should return excepion when the response code is not 200', () async {
      when(client.put(Uri.parse('$editWeightUrl$id'),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response(exceptionString, 400));

      expect(
          () async => await remoteDataSource.editSugarLevel(SugarLevelEntity(
              unit: 'unit', createdAt: DateTime.now(), value: 1400)),
          throwsA(isA<Exception>()));
    });
  });
  //delete
  group('delete weight test', () {
    String id = 'id';
    test('should return success', () {
      when(client.delete(Uri.parse('$deleteWeightUrl$id'),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response('', 200));
      final response = remoteDataSource.deleteWeight(id);
      expect(response, isA<void>());
    });
    test('should return exception', () {
      when(client.delete(Uri.parse('$deleteWeightUrl$id'),
              headers: anyNamed('headers')))
          .thenAnswer(
              (realInvocation) async => http.Response(exceptionString, 400));
      expect(() async => await remoteDataSource.deleteWeight(id),
          throwsA(isA<Exception>()));
    });
  });

  //delete blood pressure
  group('delete blood pressure test', () {
    String id = 'id';
    test('should return success', () {
      when(client.delete(Uri.parse('$deleteBloodPressureUrl$id'),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response('', 200));
      final response = remoteDataSource.deleteBloodPressureLevel(id);
      expect(response, isA<void>());
    });
    test('should return exception', () {
      when(client.delete(Uri.parse('$deleteBloodPressureUrl$id'),
              headers: anyNamed('headers')))
          .thenAnswer(
              (realInvocation) async => http.Response(exceptionString, 400));
      expect(() async => await remoteDataSource.deleteBloodPressureLevel(id),
          throwsA(isA<Exception>()));
    });
  });
//delete sugar level
  group('delete sugar level test', () {
    String id = 'id';
    test('should return success', () {
      when(client.delete(Uri.parse('$deleteSugarLevelUrl$id'),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response('', 200));
      final response = remoteDataSource.deleteSugarLevel(id);
      expect(response, isA<void>());
    });
    test('should return exception', () {
      when(client.delete(Uri.parse('$deleteSugarLevelUrl$id'),
              headers: anyNamed('headers')))
          .thenAnswer(
              (realInvocation) async => http.Response(exceptionString, 400));
      expect(() async => await remoteDataSource.deleteSugarLevel(id),
          throwsA(isA<Exception>()));
    });
  });
  //get
  group('get weights test', () {
    test('should return success', () async {
      when(client.get(Uri.parse(getWeightlistUrl),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response(''' {
                    "statusCode": "200",
                    "message": "weight found",
                    "data": [{
                        "_id": "652664a093ae8027781ba537",
                        "value": 16,
                        "_v": 0,
                        "unit": "kg",
                        "date": "2023-10-03T07:24:30.301Z",
                        "userId": "651bc106ce4f9ab103397cb3",
                        "createdAt": "2023-10-11T08:58:25.842Z",
                        "updatedAt": "2023-10-11T08:58:25.842Z"
                    }]
                }''', 200));
      final response = await remoteDataSource.getWeightList();
      expect(response, isA<List<WeightEntity>>());
    });
    test('should return exception', () {
      when(client.get(Uri.parse(getWeightlistUrl),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response('', 400));
      expect(() async => await remoteDataSource.getWeightList(),
          throwsA(isA<Exception>()));
    });
  });

  ///get blood pressure
  ///
  group('get blood pressure test', () {
    test('should return success', () async {
      when(client.get(Uri.parse(getBloodPressureListUrl),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response(''' {
                    "statusCode": "200",
                    "message": "blood pressure found",
                    "data": [{
                        "_id": "652664a093ae8027781ba537",
                        "value": 16,
                        "_v": 0,
                        "unit": "kg",
                        "systolic":120,
                        "diastolic":80,
                        "date": "2023-10-03T07:24:30.301Z",
                        "userId": "651bc106ce4f9ab103397cb3",
                        "createdAt": "2023-10-11T08:58:25.842Z",
                        "updatedAt": "2023-10-11T08:58:25.842Z"
                    }]
                }''', 200));
      final response = await remoteDataSource.getBloodPressureList();
      expect(response, isA<List<BloodPressureEntity>>());
    });
    test('should return exception', () {
      when(client.get(Uri.parse(getBloodPressureListUrl),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response('', 400));
      expect(() async => await remoteDataSource.getBloodPressureList(),
          throwsA(isA<Exception>()));
    });
  });

  //sugar level

  group('get sugar level test', () {
    test('should return success', () async {
      when(client.get(Uri.parse(getSugarLevelListUrl),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response(''' {
                    "statusCode": "200",
                    "message": "sugar level found",
                    "data": [{
                        "_id": "652664a093ae8027781ba537",
                        "value": 16,
                        "_v": 0,
                        "unit": "kg",
                        "date": "2023-10-03T07:24:30.301Z",
                        "userId": "651bc106ce4f9ab103397cb3",
                        "createdAt": "2023-10-11T08:58:25.842Z",
                        "updatedAt": "2023-10-11T08:58:25.842Z"
                    }]
                }''', 200));
      final response = await remoteDataSource.getSugarLevelList();
      expect(response, isA<List<SugarLevelEntity>>());
    });
    test('should return exception', () {
      when(client.get(Uri.parse(getWeightlistUrl),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response('', 400));
      expect(() async => await remoteDataSource.getSugarLevelList(),
          throwsA(isA<Exception>()));
    });
  });
}
