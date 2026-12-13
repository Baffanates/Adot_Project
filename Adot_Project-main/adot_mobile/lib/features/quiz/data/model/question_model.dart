import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/quiz/data/model/choices_model.dart';
import 'package:adot_mobile/features/quiz/domain/entity/question_entity.dart';

class QuestionModel extends QuestionEntity {
  QuestionModel({
    required super.question,
    required super.choices,
    required super.answer,
    required super.explanation,
    required super.explanationImage,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    String languageCode = UserSimplePrefernce.getLanguage();
    return QuestionModel(
      question: json['question'][languageCode],
      choices: Choices.fromJson(json['choices']),
      explanation: json['explanation'][languageCode],
      explanationImage: json['explanationImage'],
      answer: json['answer'],
    );
  }
}
