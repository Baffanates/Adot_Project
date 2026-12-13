import 'package:adot_mobile/features/settings/domain/entities/feedback_entity.dart';

class FeedbackModel extends FeedbackEntity {
  FeedbackModel({required super.feedback, required super.rating});
  factory FeedbackModel.fromJson(Map<String, dynamic> json) {
    return FeedbackModel(
      feedback: json['feedback'],
      rating: json['rating'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'feedback': feedback,
      'rating': rating,
    };
  }
}
