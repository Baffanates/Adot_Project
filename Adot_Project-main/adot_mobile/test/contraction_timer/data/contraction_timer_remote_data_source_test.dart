import 'dart:convert';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/contraction_timer/data/data_sources/contraction_timer_remote_data_source.dart';
import 'package:adot_mobile/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_timer_entity.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/save_contraction_timer_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../insight/data/data_sources/insight_remote_data_source_test.mocks.dart';

@GenerateNiceMocks([MockSpec<http.Client>()])
void main() {
  SharedPreferences.setMockInitialValues({
    'token': 'token',
    "userId": "userId",
  });
  UserSimplePrefernce.init();
  group('ContractionTimerRemoteDataSource', () {
    late ContractionTimerRemoteDataSourceImpl dataSource;
    late MockClient mockClient;

    setUp(() {
      mockClient = MockClient();
      dataSource = ContractionTimerRemoteDataSourceImpl(client: mockClient);
    });

    group('saveContractionTimer', () {
      final contractionTimerParams = ContractionTimerParams(
        contractionTimers: [
          ContractionTimerEntity(
              startTime: DateTime.now(), endTime: DateTime.now()),
        ],
      );
      final url = Uri.parse(saveContractionTimersUrl);

      test('should perform a POST request with correct parameters', () {
        // Arrange

        when(mockClient.post(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response('', 200));

        // Act
        final response =
            dataSource.saveContractionTimer(contractionTimerParams);

        // Assert
        expect(response, completion(isA<void>()));
      });

      test('should throw an exception if the HTTP call fails', () {
        // Arrange
        when(mockClient.post(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response('', 500));

        // Act
        final call = dataSource.saveContractionTimer(contractionTimerParams);

        // Assert
        expect(call, throwsException);
      });
    });

    group('getContractionTimers', () {

      final url = Uri.parse(getContractionTimersUrl);
      test(
          'should return a list of ContractionSessionModel if the HTTP call is successful',
          () async {
        // Arrange
        final List<Map<String, dynamic>> mockData = [];
        when(mockClient.get(url, headers: anyNamed('headers'))).thenAnswer(
            (_) async => http.Response(json.encode({'data': mockData}), 200));

        // Act
        final result = await dataSource.getContractionTimers();

        // Assert
        expect(result, <ContractionSessionModel>[]);
      });

      test('should throw an exception if the HTTP call fails', () {
        // Arrange
        when(mockClient.get(url, headers: anyNamed('headers')))
            .thenAnswer((_) async => http.Response('', 500));

        // Act
        final call = dataSource.getContractionTimers();

        // Assert
        expect(call, throwsException);
      });
    });
  });
}
