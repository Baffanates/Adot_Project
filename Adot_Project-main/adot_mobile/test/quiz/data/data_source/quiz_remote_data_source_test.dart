import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/quiz/data/data_source/quiz_remote_data_source.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_category_model.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_model.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../authentication/data/data_sources/authentication_remote_data_source_test.mocks.dart';

void main() {
  late QuizRemoteDataSourceImpl quizRemoteDataSource;
  late MockClient mockHttpClient;

  SharedPreferences.setMockInitialValues({
    'token': 'token',
    "userId": "userId",
  });
  UserSimplePrefernce.init();

  setUp(() {
    mockHttpClient = MockClient();
    quizRemoteDataSource = QuizRemoteDataSourceImpl(
      client: mockHttpClient,
    );
  });

  group('getQuiz', () {
    final quizParams = QuizParams(topicId: '1');
    final url = Uri.parse("$getQuizUrl${quizParams.topicId}");
    test('returns quiz when the http call completes successfully', () async {
      const mockResponse = '''{
                            "data": [
                              {
                               "question": {
                                  "English": "",
                                  "Amharic": ""
                                },
                                "choices": {
                                  "choiceA": {"English": "", "Amharic": ""},
                                  "choiceB": {"English": "", "Amharic": ""},
                                  "choiceC": {"English": "", "Amharic": ""},
                                  "choiceD": {"English": "", "Amharic": ""}
                                },
                                "answer": "",
                                "explanation": {"English": "", "Amharic": ""},
                                "explanationImage": "" 
                              }
                            ]
                          }''';

      final quizParams = QuizParams(topicId: '1');
      final url = Uri.parse("$getQuizUrl${quizParams.topicId}");

      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(mockResponse, 200));

      final result = await quizRemoteDataSource.getQuiz(quizParams);

      expect(result, isA<QuizModel>());
    });

    test('throws an exception when the http call completes with an error',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('Error occurred', 500));

      expect(() async => await quizRemoteDataSource.getQuiz(quizParams),
          throwsException);
    });
  });

  group("getQuizCategory", () {
    final url = Uri.parse(getQuizCategoryUrl);
    test('returns quiz category when the http call completes successfully',
        () async {
      const mockResponse = '''{"data": {"_id": "1"}}''';

      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(mockResponse, 200));

      final result = await quizRemoteDataSource.getQuizCategory();

      expect(result, isA<QuizCategoryModel>());
    });

    test('throws an exception when the http call completes with an error',
        () async {
      when(mockHttpClient.get(url, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('Error occurred', 500));

      expect(() async => await quizRemoteDataSource.getQuizCategory(),
          throwsException);
    });
  });
}
