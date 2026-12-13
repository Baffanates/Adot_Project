import 'package:adot_mobile/features/quiz/domain/entity/question_entity.dart';

class QuizEntity {
  final List<QuestionEntity> questions;

  const QuizEntity({
    required this.questions,
  });
}
