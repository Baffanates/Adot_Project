import 'dart:convert';
import 'dart:io';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/journaling/data/model/journal_model.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:http/http.dart' as http;

abstract class JournalRemoteDataSource {
  Future<JournalEntity> addJournal({required JournalEntity entity});
  Future<List<JournalEntity>> getJournal();
  Future<JournalEntity> editJournal({required JournalEntity entity});
  Future<void> deleteJournal({required String id});
  Future<List<JournalEntity>> searchJournal({required String query});
}

class JournalRemoteDataSourceImp implements JournalRemoteDataSource {
  String? get token => UserSimplePrefernce.getToken();
  String? get userId => UserSimplePrefernce.getUserId();
  http.Client client;
  JournalRemoteDataSourceImp(this.client);

  @override
  Future<JournalEntity> addJournal({required JournalEntity entity}) async {
    try {
      var request = http.MultipartRequest('POST', Uri.parse(createJournalUrl));
      request.headers.addAll({
        "Content-Type": "multiport/form-data",
        "Authorization": 'Bearer $token'
      });
      request.fields['userId'] = userId!;

      if (entity.title.isNotEmpty) {
        request.fields['title'] = entity.title;
      }

      request.fields['content'] = entity.content;

      if (entity.image != null && entity.image!.isNotEmpty) {
        for (var im in entity.image!) {
          var file = http.MultipartFile.fromBytes(
            "image",
            File(im).readAsBytesSync(),
            filename: im,
          );
          request.files.add(file);
        }
      }
      final response = await client.send(request);
      final res = await http.Response.fromStream(response);
      print(res.statusCode);
      if (res.statusCode == 200) {
        final responseJson = json.decode(res.body)['data'];
        return JournalModel.fromJson(responseJson);
      } else {
        print(res.body);
        throw Exception();
      }
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<List<JournalEntity>> getJournal() async {
    try {
      final response = await client.get(
        Uri.parse(getJournalUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        print(response.body);
        final responseJson = json.decode(response.body)['data'];
        print(responseJson);
        List<JournalEntity> journals = [];
        for (final journal in responseJson) {
          journals.add(JournalModel.fromJson(journal));
        }
        return journals;
      } else {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }

  @override
  Future<JournalEntity> editJournal({required JournalEntity entity}) async {
    try {
      print(entity.id);
      var request = http.MultipartRequest(
          'PUT', Uri.parse('$editJournalUrl${entity.id}'));

      request.headers.addAll({
        "Content-Type": "multiport/form-data",
        "Authorization": 'Bearer $token'
      });
      // request.fields['userId'] = userId!;

      request.fields['title'] = entity.title;

      request.fields['content'] = entity.content;
      if (entity.imageArray != null && entity.imageArray!.isNotEmpty) {
        for (String imUrl in entity.imageArray!) {
          request.fields['imageArray'] = imUrl;
        }
      }

      if (entity.image != null && entity.image!.isNotEmpty) {
        for (var im in entity.image!) {
          var file = http.MultipartFile.fromBytes(
            "image",
            File(im).readAsBytesSync(),
            filename: im,
          );
          request.files.add(file);
        }
      }
      final response = await client.send(request);
      final res = await http.Response.fromStream(response);
      print(res.statusCode);
      if (res.statusCode == 200) {
        final responseJson = json.decode(res.body)['data'];
        return JournalModel.fromJson(responseJson);
      } else {
        print(res.body);
        throw Exception();
      }
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> deleteJournal({required String id}) async {
    try {
      final response = await client.delete(
        Uri.parse('$deleteJournalUrl$id'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode != 200) {
        throw Exception();
      }
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<JournalEntity>> searchJournal({required String query}) async {
    try {
      final response = await client.post(
        Uri.parse('$searchJournalUrl$query'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        print(response.body);
        final responseJson = json.decode(response.body)['data'];
        print(responseJson);
        List<JournalEntity> journals = [];
        for (final journal in responseJson) {
          journals.add(JournalModel.fromJson(journal));
        }
        return journals;
      } else {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }
}
