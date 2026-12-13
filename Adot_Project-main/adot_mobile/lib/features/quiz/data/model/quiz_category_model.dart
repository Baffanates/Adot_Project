import 'dart:math';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/quiz/domain/entity/quiz_category_entity.dart';

class QuizCategoryModel extends QuizCategoryEntity {
  QuizCategoryModel({
    required super.id,
    required super.title,
  });

  factory QuizCategoryModel.fromJson(Map<String, dynamic> json) {
    String languageCode = UserSimplePrefernce.getLanguage();
    var rng = Random();
    return QuizCategoryModel(
      id: json['_id'],
      title: quizCatchyPhrase[rng.nextInt(11)],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
    };
  }
}
