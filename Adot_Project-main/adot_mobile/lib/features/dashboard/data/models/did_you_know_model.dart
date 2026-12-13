import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';

class DidYouKnowModel extends DidYouKnowEntity {
  DidYouKnowModel(
      {required super.category,
      required super.text,
      required super.trimester,
      required super.day});

  factory DidYouKnowModel.fromJson(Map<String, dynamic> json) {
    final String language =
        UserSimplePrefernce.getLanguage() == "English" ? "en" : "am";
    return DidYouKnowModel(
        category: json['category'][language] ?? json['category']['en'],
        text: json['text'][language] ?? json['text']['en'],
        trimester: json['trimester'],
        day: json['day']);
  }
  Map<String, dynamic> toJson() {
    return {
      'category': category,
      'text': text,
      'trimester': trimester,
      'day': day
    };
  }
}
