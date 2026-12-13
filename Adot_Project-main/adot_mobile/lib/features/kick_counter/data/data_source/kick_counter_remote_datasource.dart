import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/kick_counter/data/model/kick_model.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:http/http.dart' as http;

abstract class KickCounterRemoteDataSource {
  Future<void> deleteKickData({required String id});
  Future<List<KickEntity>> getKickListData();
  Future<KickEntity> updateKickData({required KickEntity entity});
  Future<KickEntity> addKickData({required KickEntity entity});
}

class KickCounterRemoteDataSourceImplementation
    implements KickCounterRemoteDataSource {
  http.Client client;
  KickCounterRemoteDataSourceImplementation(this.client);
  String? get token => UserSimplePrefernce.getToken();

  String? get userId => UserSimplePrefernce.getUserId();
  @override
  Future<KickEntity> addKickData({required KickEntity entity}) async {
    try {
      final response = await client.post(Uri.parse(createKickUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({
            'count': entity.count,
            'userId': userId,
          }));
      if (response.statusCode != 200) {
        throw Exception();
      }

      final result = jsonDecode(response.body);

      return KickModel.fromJson(result['data']);
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }

  @override
  Future<void> deleteKickData({required String id}) async {
    try {
      final response = await client.delete(
        Uri.parse('$deleteKickUrl$id'),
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
  Future<List<KickEntity>> getKickListData() async {
    try {
      final response = await client.get(
        Uri.parse(getListKickUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      if (response.statusCode != 200) {
        throw Exception();
      }
      final result = jsonDecode(response.body);

      // print(response.body);
      List<KickEntity> kickList = [];
      for (int i = 0; i < result['data'].length; i++) {
        kickList.add(KickModel.fromJson(result['data'][i]));
      }
      return kickList;
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<KickEntity> updateKickData({required KickEntity entity}) async {
    try {
      final response = await client.put(Uri.parse('$updateKickUrl${entity.id}'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode({
            'count': entity.count,
          }));
      if (response.statusCode != 200) {
        throw Exception();
      }
      final result = jsonDecode(response.body);
      print(response.body);
      return KickModel.fromJson(result['data']);
    } catch (e) {
      print(e);
      throw Exception();
    }
  }
}
