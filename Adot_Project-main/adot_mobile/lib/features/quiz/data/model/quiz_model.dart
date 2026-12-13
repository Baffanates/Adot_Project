import 'package:adot_mobile/features/quiz/data/model/question_model.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_entity.dart';

class QuizModel extends QuizEntity {
  QuizModel({
    required super.questions,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      questions: List<QuestionModel>.from(
          json['data'].map((x) => QuestionModel.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'questions': questions,
    };
  }
}
