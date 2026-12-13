import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/features/kick_counter/data/model/kick_model.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:hive/hive.dart';

abstract class KickCounterLocalDataSource {
  Future<void> deleteKickData({required String id});
  Future<List<KickEntity>?> getKickListData();
  Future<void> updateKickData({required KickModel entity});
  Future<void> addKickData({required KickEntity entity});
}

class KickCounterLocalDataSourceImpl implements KickCounterLocalDataSource {
  @override
  Future<void> addKickData({required KickEntity entity}) async {
    try {
      var box = await Hive.openBox(kickBox);
      await box.put(
          entity.id,
          jsonEncode({
            "id": entity.id,
            "count": entity.count,
            "createdAt": entity.createdAt!.toIso8601String(),
          }));
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> deleteKickData({required String id}) {
    // TODO: implement deleteKickData
    throw UnimplementedError();
  }

  @override
  Future<List<KickEntity>?> getKickListData() async {
    try {
      var box = await Hive.openBox(kickBox);
      var kicks = await box.values;
      print(kicks);

      if (kicks.isEmpty) {
        return null;
      }
      return kicks.map((kick) => KickModel.fromJson(jsonDecode(kick))).toList();
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> updateKickData({required KickModel entity}) {
    // TODO: implement updateKickData
    throw UnimplementedError();
  }
}
