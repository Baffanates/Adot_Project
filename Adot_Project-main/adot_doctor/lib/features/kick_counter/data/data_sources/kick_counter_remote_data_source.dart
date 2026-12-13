import 'dart:convert';

import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/kick_counter/data/model/kick_model.dart';
import 'package:adot_doctor/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_doctor/features/kick_counter/domain/usecase/get_kick_list_usecase.dart';
import 'package:http/http.dart' as http;

abstract class KickCounterRemoteDataSource {
  Future<List<KickEntity>> getKickListData(GetKickListParam params);
}

class KickCounterRemoteDataSourceImplementation
    implements KickCounterRemoteDataSource {
  http.Client client;
  KickCounterRemoteDataSourceImplementation(this.client);
  String? get token => UserSimplePrefernce.getToken();

  String? get userId => UserSimplePrefernce.getUserId();

  @override
  Future<List<KickEntity>> getKickListData(GetKickListParam params) async {
    try {
      final response = await client.get(
        Uri.parse(kickCounterUrl + '${params.patientId}'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      if (response.statusCode != 200) {
        throw Exception();
      }
      final result = jsonDecode(response.body);
      return (result['data'] as List)
          .map((e) => KickModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception();
    }
  }
}
