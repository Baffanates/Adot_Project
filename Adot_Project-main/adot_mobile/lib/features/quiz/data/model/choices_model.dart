import 'package:adot_mobile/core/shared_preference.dart';

class Choices {
  final List<String> ch;

  Choices({
    required this.ch,
  });

  factory Choices.fromJson(Map<String, dynamic> json) {
    String languageCode = UserSimplePrefernce.getLanguage();
    return Choices(
      ch: [
        json['choiceA'][languageCode],
        json['choiceB'][languageCode],
        json['choiceC'][languageCode],
        json['choiceD'][languageCode],
      ],
    );
  }
}
