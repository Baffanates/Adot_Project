import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:hive_flutter/adapters.dart';

abstract class ContractionTimerLocalDataSource {
  Future<List<ContractionSessionModel>> getContractionTimers();
  Future<void> saveContractionTimers(
      {required List<ContractionSessionModel> contractionSessions});
}

class ContractionTimerLocalDataSourceImpl
    implements ContractionTimerLocalDataSource {
  @override
  Future<List<ContractionSessionModel>> getContractionTimers() async {
    try {
      var box = await Hive.openBox(contractionBox);
      var contractionTimers = await box.get('contractionTimers');
      if (contractionTimers != null) {
        var contractionTimersList = jsonDecode(contractionTimers);
        return contractionTimersList
            .map<ContractionSessionModel>(
                (e) => ContractionSessionModel.fromJson(e))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> saveContractionTimers(
      {required List<ContractionSessionModel> contractionSessions}) async {
    try {
      var box = await Hive.openBox(contractionBox);
      List<Map<String, dynamic>> jsonList = contractionSessions
          .map((ContractionSessionModel obj) => obj.toJson())
          .toList();
      String jsonString = json.encode(jsonList);

      box.put('contractionTimers', jsonString);
      return Future.value();
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }
}
