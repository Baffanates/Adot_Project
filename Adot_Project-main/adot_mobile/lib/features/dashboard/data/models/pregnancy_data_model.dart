import 'package:adot_mobile/features/dashboard/domain/entities/pregnancy_data_entity.dart';

class PregnancyDataModel extends PregnancyDataEntity {
  PregnancyDataModel({
    required super.weekOfPregnancy,
    required super.trimester,
    required super.months,
    required super.remainingDays,
    required super.progressPercent,
    required super.smallImageUrl,
    required super.largeImageUrl,
  });
  factory PregnancyDataModel.fromJson(Map<String, dynamic> json) {
    return PregnancyDataModel(
      weekOfPregnancy: json['weekOfPregnancy'],
      trimester: json['trimester'],
      months: json['months'],
      remainingDays: json['remainingDays'],
      progressPercent: double.parse(json['progressPercent'].toString()),
      smallImageUrl: json['small'],
      largeImageUrl: json['large'],
    );
  }

  // to json
  Map<String, dynamic> toJson() {
    return {
      'weekOfPregnancy': weekOfPregnancy,
      'trimester': trimester,
      'months': months,
      'remainingDays': remainingDays,
      'progressPercent': progressPercent,
      'small': smallImageUrl,
      'large': largeImageUrl,
    };
  }
}
