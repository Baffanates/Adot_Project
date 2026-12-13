import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/quiz/data/model/question_model.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_category_model.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_model.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:http/http.dart' as http;

abstract class QuizRemoteDataSource {
  Future<QuizModel> getQuiz(QuizParams params);
  Future<QuizCategoryModel> getQuizCategory();
}

class QuizRemoteDataSourceImpl implements QuizRemoteDataSource {

  final http.Client client;

  String? get token => UserSimplePrefernce.getToken();

  QuizRemoteDataSourceImpl({required this.client});

  @override
  Future<QuizModel> getQuiz(QuizParams params) async {
    try {
      final response = await client.get(
        Uri.parse(
          "$getQuizUrl${params.topicId}",
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        List<QuestionModel> questionModel = responseJson
            .map<QuestionModel>((e) => QuestionModel.fromJson(e))
            .toList();

        return QuizModel(questions: questionModel);
      } else {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }

  @override
  Future<QuizCategoryModel> getQuizCategory() async {
    try {
      final response = await client.get(
        Uri.parse(
          getQuizCategoryUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return QuizCategoryModel.fromJson(responseJson);
      } else {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }
}
