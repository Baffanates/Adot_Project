import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/features/dashboard/data/models/pregnancy_data_model.dart';
import 'package:hive_flutter/adapters.dart';

abstract class DashboardLocalDataSource {
  Future<void> cachePregnancyData(PregnancyDataModel data);
  Future<PregnancyDataModel> getCachedPregnancyData();
}

class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  @override
  Future<void> cachePregnancyData(PregnancyDataModel data) async {
    try {
      var box = await Hive.openBox(dashboardBox);
      box.put('pregnancyData', data.toJson());
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<PregnancyDataModel> getCachedPregnancyData() async {
    try {
      var box = await Hive.openBox(dashboardBox);
      var value = box.get('pregnancyData');
      if(value == null){
        throw Exception();
      }
      return PregnancyDataModel.fromJson(value);
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }
}
