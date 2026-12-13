import 'package:adot_mobile/features/quiz/data/model/choices_model.dart';

class QuestionEntity {
  final String question;
  final Choices choices;
  final String explanation;
  final String explanationImage;
  final String answer;

  QuestionEntity({
    required this.question,
    required this.choices,
    required this.explanation,
    required this.explanationImage,
    required this.answer,
  });
}


