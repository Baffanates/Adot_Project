import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/dashboard/data/data_sources/dashboard_remote_data_source.dart';
import 'package:adot_mobile/features/dashboard/data/models/pregnancy_data_model.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../authentication/data/data_sources/authentication_remote_data_source_test.mocks.dart';

@GenerateNiceMocks([MockSpec<http.Client>()])
void main() {
  late MockClient mockHttpClient;
  late DashboardRemoteDataSourceImpl dataSource;

  SharedPreferences.setMockInitialValues({
    'token': 'token',
    "userId": "userId",
  });
  UserSimplePrefernce.init();

  setUp(() {
    mockHttpClient = MockClient();
    dataSource = DashboardRemoteDataSourceImpl(client: mockHttpClient);
  });

  group('getPregnancyData', () {
    final pregnancyDataModel = PregnancyDataModel(
      weekOfPregnancy: 1,
      trimester: 1,
      months: 1,
      remainingDays: 1,
      progressPercent: 1.0,
      smallImageUrl: 'smallImageUrl',
      largeImageUrl: 'largeImageUrl',
    );

    final url = Uri.parse(pregnancyDataUrl);

    test(
        'should return PregnancyDataModel when the response code is 200 (success)',
        () async {
      // Arrange
      when(mockHttpClient.get(url, headers: anyNamed('headers'))).thenAnswer(
          (_) async => http.Response(
              jsonEncode({'data': pregnancyDataModel.toJson()}), 200));

      // Act
      final result = await dataSource.getPregnancyData();

      // Assert
      expect(result, isA<PregnancyDataModel>());
    });

    test('should throw a ServerException when the status code is not 200',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 400));

      expect(
          () => dataSource.getPregnancyData(), throwsA(isA<ServerException>()));
    });

    test('should throw a ServerException when the HTTP request fails',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenThrow(Exception());

      expect(
          () => dataSource.getPregnancyData(), throwsA(isA<ServerException>()));
    });
  });

  group("getDidYouKnow", () {
    final url = Uri.parse(didYouKnowUrl);
    const response =
        '{"data":{"category": {"en": "", "am": ""}, "text": {"en": "", "am": ""}, "trimester": 1, "day": 1}}';
    test(
        'should return DidYouKnowEntity when the response code is 200 (success)',
        () async {
      // Arrange
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(response, 200));

      // Act
      final result = await dataSource.getDidYouKnow();

      // Assert
      expect(result, isA<DidYouKnowEntity>());
    });

    test('should throw a ServerException when the status code is not 200',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 400));

      expect(() => dataSource.getDidYouKnow(), throwsA(isA<ServerException>()));
    });

    test('should throw a ServerException when the HTTP request fails',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenThrow(Exception());

      expect(() => dataSource.getDidYouKnow(), throwsA(isA<ServerException>()));
    });
  });

  group("getDidYouKnowByDay", () {
    const day = 1;

    final url = Uri.parse("$didYouKnoByDayUrl/$day");
    const response =
        '{"data":{"category": {"en": "", "am": ""}, "text": {"en": "", "am": ""}, "trimester": 1, "day": 1}}';

    test(
        'should return DidYouKnowEntity when the response code is 200 (success)',
        () async {
      // Arrange
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(response, 200));

      // Act
      final result = await dataSource.getDidYouKnowByDay(day);

      // Assert
      expect(result, isA<DidYouKnowEntity>());
    });

    test('should throw a ServerException when the status code is not 200',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers'))).thenAnswer(
          (_) async => http.Response('{"message":"Bad Request"}', 400));

      expect(() => dataSource.getDidYouKnowByDay(day),
          throwsA(isA<ServerException>()));
    });

    test('should throw a ServerException when the HTTP request fails',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenThrow(Exception());

      expect(() => dataSource.getDidYouKnowByDay(day),
          throwsA(isA<ServerException>()));
    });
  });
}
