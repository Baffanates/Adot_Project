import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/insight/data/models/insight_model.dart';
import 'package:adot_mobile/features/insight/domain/usecases/active_channels_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_insights_by_topic_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;
import 'package:adot_mobile/features/insight/data/models/topic_model.dart';
import 'package:adot_mobile/features/insight/data/data_sources/insight_remote_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'insight_remote_data_source_test.mocks.dart';

@GenerateNiceMocks([MockSpec<http.Client>()])
void main() {
  late MockClient mockHttpClient;
  late InsightRemoteDataSourceImpl dataSource;

  SharedPreferences.setMockInitialValues({
    'token': 'token',
    "userId": "userId",
  });
  UserSimplePrefernce.init();
  setUp(() {
    mockHttpClient = MockClient();
    dataSource = InsightRemoteDataSourceImpl(client: mockHttpClient);
  });

  group('getRecentActiveChannels', () {
    final activeChannelsParams = ActiveChannelsParams(threshold: 10);

    const jsonResponse =
        ' {"statusCode": "200","message": "Topics with recent insights found","data": ['
        '{"_id": "1","thumbnailImage": "","versions": [{"language": "English","title": "Topic 1","description": "","_id": "1"}],"category": "1","rank": 1,"createdAt": "","updatedAt": "","coveragePercentage": 0, "insights": [] }]}';

    final List<TopicModel> expectedList = [
      TopicModel(
          id: '1',
          title: 'Topic 1',
          thumbnailImage: '',
          description: '',
          progress: 0,
          rank: 1,
          insights: [])
    ];

    final url =
        Uri.parse("$getRecentInsights/${activeChannelsParams.threshold}");

    test('should return a list of TopicModel when the response code is 200',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(jsonResponse, 200));

      final result = await dataSource.getRecentActiveChannels(
          activeChannelsParams: activeChannelsParams);

      expect(result.first.title, equals(expectedList.first.title));
    });

    // Failed state
    test('should throw a ServerException when the status code is not 200',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 400));

      expect(
          () => dataSource.getRecentActiveChannels(
              activeChannelsParams: activeChannelsParams),
          throwsA(isA<ServerException>()));
    });

    // Exception state
    test('should throw a ServerException when the HTTP request fails',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenThrow(Exception());

      expect(
          () => dataSource.getRecentActiveChannels(
              activeChannelsParams: activeChannelsParams),
          throwsA(isA<ServerException>()));
    });
  });

  group('getInsightsByTopic', () {
    test(
        'should return a list of Insights by topic when the response code is 200',
        () async {
      final insightParams = InsightParms(topidId: '');

      const jsonResponse = '''{
                          "data": {
                              "topic": {
                                  "_id": "",
                                  "thumbnailImage": "",
                                  "versions": [
                                      {
                                          "language": "English",
                                          "title": "",
                                          "description": "",
                                          "_id": "6564956f33c2e581cb4f904d"
                                      }
                                  ],
                                  "category": "652eed1e12557e233c692110",
                                  "rank": 1,
                                  "createdAt": "2023-09-27T10:07:22.658Z",
                                  "updatedAt": "2023-09-27T10:07:22.658Z",
                                  "coveragePercentage": 0
                              },
                              "insights": []
                              }
                        }''';

      final url = Uri.parse(
        '$getInsightsByTopicUrl/${insightParams.topidId}/',
      );
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(jsonResponse, 200));

      final result =
          await dataSource.getInsightsByTopic(insightParms: insightParams);

      expect(result, isA<TopicModel>());
    });

    test('should throw a ServerException when the status code is not 200',
        () async {
      final insightParams = InsightParms(topidId: '');

      final url = Uri.parse(
        '$getInsightsByTopicUrl/${insightParams.topidId}/',
      );
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 400));

      expect(() => dataSource.getInsightsByTopic(insightParms: insightParams),
          throwsA(isA<ServerException>()));
    });

    test('should throw a ServerException when the HTTP request fails',
        () async {
      final insightParams = InsightParms(topidId: '');

      final url = Uri.parse(
        '$getInsightsByTopicUrl/${insightParams.topidId}/',
      );
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenThrow(Exception());

      expect(() => dataSource.getInsightsByTopic(insightParms: insightParams),
          throwsA(isA<ServerException>()));
    });
  });

  group('getSingleInsight', () {
    test('should return an Insight when the response code is 200', () async {
      final insightParams =
          SingleInsightParams(insightId: '652fb78b18634a6f3228052b');

      const jsonResponse = '''{
                          "data": {
                                  "isSaved": false,
                                  "isRead": false,
                                  "nextInsights" : [],
                                  "insight" : {
                                    "_id": "652fb78b18634a6f3228052b",
                                  "versions": [
                                      {
                                          "language": "English",
                                          "title": "",
                                          "content": "",
                                          "_id": "65648b3e3c1c083f0e549688"
                                      }
                                  ],
                                  "topic": "6513fedaf79740a35e6926f9",
                                  "category": "652eed1e12557e233c692110",
                                  "stage": 1,
                                  "thumbnailImage": "",
                                  "reference": [
                                      "chatGPT"
                                  ],
                                  "reviewer": "651bc93cd6c08a8112c520d2",
                                  "rank": 1,
                                  "status": true,
                                  "createdAt": "2023-10-18T10:46:35.459Z",
                                  "updatedAt": "2023-10-18T10:46:35.459Z"
                                  }
                            }}''';

      final url = Uri.parse(
        '$getInsightUrl/${insightParams.insightId}/',
      );
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(jsonResponse, 200));

      final result =
          await dataSource.getSingleInsight(insightParms: insightParams);

      expect(result, isA<InsightModel>());
    });

    test('should throw a ServerException when the status code is not 200',
        () async {
      final insightParams =
          SingleInsightParams(insightId: '652fb78b18634a6f3228052b');

      final url = Uri.parse(
        '$getInsightUrl/${insightParams.insightId}/',
      );
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 400));

      expect(() => dataSource.getSingleInsight(insightParms: insightParams),
          throwsA(isA<ServerException>()));
    });

    test('should throw a ServerException when the HTTP request fails',
        () async {
      final insightParams =
          SingleInsightParams(insightId: '652fb78b18634a6f3228052b');

      final url = Uri.parse(
        '$getInsightUrl/${insightParams.insightId}/',
      );
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenThrow(Exception());

      expect(() => dataSource.getSingleInsight(insightParms: insightParams),
          throwsA(isA<ServerException>()));
    });
  });
  group('getTodaysInsights', () {
    test(
        'should return a list of todays Insights when the response code is 200',
        () async {
      const jsonResponse = '''{
              "data": [
                  {
                      "_id": "652fb78b18634a6f3228052b",
                      "versions": [
                          {
                              "language": "English",
                              "title": "Early Pregnancy Symptoms",
                              "content": "",
                              "_id": "65648b3e3c1c083f0e549688"
                          }
                      ],
                      "topic": "6513fedaf79740a35e6926f9",
                      "category": "652eed1e12557e233c692110",
                      "stage": 1,
                      "thumbnailImage": "",
                      "reference": [
                          "chatGPT"
                      ],
                      "reviewer": "651bc93cd6c08a8112c520d2",
                      "rank": 1,
                      "status": true,
                      "createdAt": "2023-10-18T10:46:35.459Z",
                      "updatedAt": "2023-10-18T10:46:35.459Z"
                  }
                  ]
        }''';

      final url = Uri.parse(getTodaysInsightUrl);
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(jsonResponse, 200));

      final result = await dataSource.getTodaysInsights();

      expect(result, isA<List<InsightModel>>());
    });

    test('should throw a ServerException when the status code is not 200',
        () async {
      final url = Uri.parse(getTodaysInsightUrl);
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 400));

      expect(() => dataSource.getTodaysInsights(),
          throwsA(isA<ServerException>()));
    });

    test('should throw a ServerException when the HTTP request fails',
        () async {
      final url = Uri.parse(getTodaysInsightUrl);
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenThrow(Exception());

      expect(() => dataSource.getTodaysInsights(),
          throwsA(isA<ServerException>()));
    });
  });

  group('getSavedInsights', () {
    test('should return a list of saved Insights when the response code is 200',
        () async {
      const jsonResponse = '''{
              "data": [
                  {
                      "_id": "652fb78b18634a6f3228052b",
                      "versions": [
                          {
                              "language": "English",
                              "title": "Early Pregnancy Symptoms",
                              "content": "",
                              "_id": "65648b3e3c1c083f0e549688"
                          }
                      ],
                      "topic": "6513fedaf79740a35e6926f9",
                      "category": "652eed1e12557e233c692110",
                      "stage": 1,
                      "thumbnailImage": "",
                      "reference": [
                          "chatGPT"
                      ],
                      "reviewer": "651bc93cd6c08a8112c520d2",
                      "rank": 1,
                      "status": true,
                      "createdAt": "2023-10-18T10:46:35.459Z",
                      "updatedAt": "2023-10-18T10:46:35.459Z"
                  }
                  ]
        }''';

      final url = Uri.parse(getSavedInsightsUrl);
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(jsonResponse, 200));

      final result = await dataSource.getSavedInsights();

      expect(result, isA<List<InsightModel>>());
    });

    test('should throw a ServerException when the status code is not 200',
        () async {
      final url = Uri.parse(getSavedInsightsUrl);
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 400));

      expect(
          () => dataSource.getSavedInsights(), throwsA(isA<ServerException>()));
    });

    test('should throw a ServerException when the HTTP request fails',
        () async {
      final url = Uri.parse(getSavedInsightsUrl);
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenThrow(Exception());

      expect(
          () => dataSource.getSavedInsights(), throwsA(isA<ServerException>()));
    });
  });

  group('getSearchedInsights', () {
    test(
        'should return a list of searched saved Insights when the response code is 200',
        () async {
      final searchParams =
          SearchParams(searchQuery: 'searchQuery', insightType: 'saved');
      const jsonResponse = '''{
              "data": [
                  {
                      "_id": "652fb78b18634a6f3228052b",
                      "versions": [
                          {
                              "language": "English",
                              "title": "Early Pregnancy Symptoms",
                              "content": "",
                              "_id": "65648b3e3c1c083f0e549688"
                          }
                      ],
                      "topic": "6513fedaf79740a35e6926f9",
                      "category": "652eed1e12557e233c692110",
                      "stage": 1,
                      "thumbnailImage": "",
                      "reference": [
                          "chatGPT"
                      ],
                      "reviewer": "651bc93cd6c08a8112c520d2",
                      "rank": 1,
                      "status": true,
                      "createdAt": "2023-10-18T10:46:35.459Z",
                      "updatedAt": "2023-10-18T10:46:35.459Z"
                  }
                  ]
        }''';

      final url =
          Uri.parse("$searchSavedInsightsUrl${searchParams.searchQuery}");
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(jsonResponse, 200));

      final result = await dataSource.getSearchedInsights(searchParams);

      expect(result, isA<List<InsightModel>>());
    });

    test(
        'should return a list of all searched Insights when the response code is 200',
        () async {
      final searchParams =
          SearchParams(searchQuery: 'searchQuery', insightType: 'all');
      const jsonResponse = '''{
              "data": [
                  {
                      "_id": "652fb78b18634a6f3228052b",
                      "versions": [
                          {
                              "language": "English",
                              "title": "Early Pregnancy Symptoms",
                              "content": "",
                              "_id": "65648b3e3c1c083f0e549688"
                          }
                      ],
                      "topic": "6513fedaf79740a35e6926f9",
                      "category": "652eed1e12557e233c692110",
                      "stage": 1,
                      "thumbnailImage": "",
                      "reference": [
                          "chatGPT"
                      ],
                      "reviewer": "651bc93cd6c08a8112c520d2",
                      "rank": 1,
                      "status": true,
                      "createdAt": "2023-10-18T10:46:35.459Z",
                      "updatedAt": "2023-10-18T10:46:35.459Z"
                  }
                  ]
        }''';
      final url =
          Uri.parse("$getSearchedInsightsUrl${searchParams.searchQuery}");
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(jsonResponse, 200));

      final result = await dataSource.getSearchedInsights(searchParams);

      expect(result, isA<List<InsightModel>>());
    });
    test(
        'should return a list of todays searched Insights when the response code is 200',
        () async {
      final searchParams =
          SearchParams(searchQuery: 'searchQuery', insightType: '');
      const jsonResponse = '''{
              "data": [
                  {
                      "_id": "652fb78b18634a6f3228052b",
                      "versions": [
                          {
                              "language": "English",
                              "title": "Early Pregnancy Symptoms",
                              "content": "",
                              "_id": "65648b3e3c1c083f0e549688"
                          }
                      ],
                      "topic": "6513fedaf79740a35e6926f9",
                      "category": "652eed1e12557e233c692110",
                      "stage": 1,
                      "thumbnailImage": "",
                      "reference": [
                          "chatGPT"
                      ],
                      "reviewer": "651bc93cd6c08a8112c520d2",
                      "rank": 1,
                      "status": true,
                      "createdAt": "2023-10-18T10:46:35.459Z",
                      "updatedAt": "2023-10-18T10:46:35.459Z"
                  }
                  ]
        }''';
      final url =
          Uri.parse("$searchTodaysInsightsUrl${searchParams.searchQuery}");
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(jsonResponse, 200));

      final result = await dataSource.getSearchedInsights(searchParams);

      expect(result, isA<List<InsightModel>>());
    });

    test('should throw a ServerException when the status code is not 200',
        () async {
      final searchParams =
          SearchParams(searchQuery: 'searchQuery', insightType: 'saved');
      final url =
          Uri.parse("$searchSavedInsightsUrl${searchParams.searchQuery}");
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 400));

      expect(() => dataSource.getSearchedInsights(searchParams),
          throwsA(isA<ServerException>()));
    });

    test('should throw a ServerException when the HTTP request fails',
        () async {
      final searchParams =
          SearchParams(searchQuery: 'searchQuery', insightType: 'saved');
      final url =
          Uri.parse("$searchSavedInsightsUrl${searchParams.searchQuery}");
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenThrow(Exception());

      expect(() => dataSource.getSearchedInsights(searchParams),
          throwsA(isA<ServerException>()));
    });
  });

  group('saveInsight', () {
    test('should save an insight', () {
      final insightParams =
          SingleInsightParams(insightId: '652fb78b18634a6f3228052b');

      final url = Uri.parse(additionalVitalsUrl);
      when(mockHttpClient.put(url,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response('', 200));

      final result = dataSource.saveInsight(insightParms: insightParams);

      expect(result, completion(isA<void>()));
    });

    test('should throw a ServerException when the status code is not 200',
        () async {
      final insightParams =
          SingleInsightParams(insightId: '652fb78b18634a6f3228052b');

      final url = Uri.parse(additionalVitalsUrl);
      when(mockHttpClient.put(url,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response('', 400));

      expect(() => dataSource.saveInsight(insightParms: insightParams),
          throwsA(isA<ServerException>()));
    });

    test('should throw a ServerException when the HTTP request fails',
        () async {
      final insightParams =
          SingleInsightParams(insightId: '652fb78b18634a6f3228052b');

      final url = Uri.parse(additionalVitalsUrl);
      when(mockHttpClient.put(url,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenThrow(Exception());

      expect(() => dataSource.saveInsight(insightParms: insightParams),
          throwsA(isA<ServerException>()));
    });
  });

  group('markAsRead', () {
    final insightParams = SingleInsightParams(insightId: '123');
    final url = Uri.parse(
      '$markAsReadInsightsUrl/${insightParams.insightId}',
    );
    test('should call the markAsRead endpoint with the correct parameters',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 200));

      final result = dataSource.markAsRead(insightParms: insightParams);

      expect(result, completion(isA<void>()));
    });

    test('should throw a ServerException when the status code is not 200',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 400));

      expect(() => dataSource.markAsRead(insightParms: insightParams),
          throwsA(isA<ServerException>()));
    });
    test('should throw a ServerException when the HTTP request fails',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenThrow(Exception());

      expect(() => dataSource.markAsRead(insightParms: insightParams),
          throwsA(isA<ServerException>()));
    });
  });
}
