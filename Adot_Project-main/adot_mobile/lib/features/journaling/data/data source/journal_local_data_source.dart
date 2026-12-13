import 'dart:convert';

import 'package:adot_mobile/features/journaling/data/model/journal_model.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:hive/hive.dart';

abstract class JournalLocalDataSource {
  Future<void> addJournal({required JournalEntity entity});
  Future<List<JournalEntity>> getJournal();
  Future<void> editJournal({required JournalModel entity});
  Future<void> deleteJournal({required String id});
  Future<List<JournalEntity>> searchJournal({required String query});
}

class JournalLocalDataSourceImpl implements JournalLocalDataSource {
  @override
  Future<void> deleteJournal({required String id}) async {
    try {} catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<JournalEntity>> getJournal() async {
    try {
      var box = await Hive.openBox('journal');
      var data = box.values;
      if (data.isEmpty) return [];
      print(data);
      return data.map((e) => JournalModel.fromJson(jsonDecode(e))).toList();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<JournalEntity>> searchJournal({required String query}) {
    // TODO: implement searchJournal
    throw UnimplementedError();
  }

  @override
  Future<void> addJournal({required JournalEntity entity}) async {
    try {
      var box = await Hive.openBox('journal');
      await box.put(
          entity.id,
          jsonEncode({
            "_id": entity.id,
            "title": entity.title,
            "content": entity.content,
            "imageArray": entity.imageArray == null
                ? []
                : List<dynamic>.from(entity.imageArray!.map((x) => x)),
            "voice": entity.voice,
            "voiceUrl": entity.voiceUrl,
            "imageUrl": entity.imageUrl,
            "userId": entity.userId,
            "createdAt": entity.createdAt?.toIso8601String(),
            "updatedAt": entity.updatedAt?.toIso8601String(),
          }));
    } catch (e) {
      print(e.toString());
      throw Exception(e.toString());
    }
  }

  @override
  Future<void> editJournal({required JournalModel entity}) {
    // TODO: implement editJournal
    throw UnimplementedError();
  }
}
