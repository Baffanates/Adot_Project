import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/features/insight/data/models/insight_model.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:hive_flutter/adapters.dart';

abstract class InsightLocalDataSource {
  Future<List<InsightModel>> getSavedInsights();
  Future<void> saveInsight(InsightModel insight);
  Future<InsightModel> getInsight(SingleInsightParams params);
  Future<void> markAsRead(String insightId);
}

class InsightLocalDataSourceImpl implements InsightLocalDataSource {
  @override
  Future<List<InsightModel>> getSavedInsights() async {
    try {
      var box = await Hive.openBox(insightBox);
      var result = box.values;
      return result.map<InsightModel>((e) => InsightModel.fromJson(e)).toList();
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<InsightModel> getInsight(SingleInsightParams params) async {
    try {
      var box = await Hive.openBox(insightBox);
      var result = box.get(params.insightId);
      if (result == null) {
        throw Exception();
      } else {
        return InsightModel.fromJson(result);
      }
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> saveInsight(InsightModel insight) async {
    try {
      var box = await Hive.openBox(insightBox);
      if (box.containsKey(insight.id)) {
        box.delete(insight.id);
      } else {
        box.put(insight.id, insight.toJson());
      }
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> markAsRead(String insightId) async {
    try {
      var box = await Hive.openBox(insightBox);
      if (box.containsKey(insightId)) {
        var result = await box.get(insightId);
        var insight = InsightModel.fromJson(result);
        insight.isRead = !insight.isRead!;
        box.put(insightId, insight.toJson());
      }
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }
}
