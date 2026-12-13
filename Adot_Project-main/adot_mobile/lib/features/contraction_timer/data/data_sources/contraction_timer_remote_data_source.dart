import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:adot_mobile/features/contraction_timer/data/models/contraction_timer_model.dart';
import 'package:adot_mobile/features/contraction_timer/domain/usecases/save_contraction_timer_usecase.dart';
import 'package:http/http.dart' as http;

abstract class ContractionTimerRemoteDataSource {
  Future<void> saveContractionTimer(
      ContractionTimerParams contractionTimerParams);
  Future<List<ContractionSessionModel>> getContractionTimers();
}

class ContractionTimerRemoteDataSourceImpl
    implements ContractionTimerRemoteDataSource {
  String? get token => UserSimplePrefernce.getToken();
  String? get userId => UserSimplePrefernce.getUserId();

  final http.Client client;

  ContractionTimerRemoteDataSourceImpl({required this.client});
  @override
  Future<void> saveContractionTimer(
      ContractionTimerParams contractionTimerParams) async {
    try {
      final response = await client.post(
          Uri.parse(
            saveContractionTimersUrl,
          ),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: json.encode(
            {
              "userId": userId,
              "startTime": contractionTimerParams
                  .contractionTimers.first.startTime
                  .toIso8601String(),
              "endTime": contractionTimerParams.contractionTimers.last.endTime
                  .toIso8601String(),
              "contractions": contractionTimerParams.contractionTimers
                  .map(
                    (e) => ContractionTimerModel(
                            startTime: e.startTime, endTime: e.endTime)
                        .toJson(),
                  )
                  .toList(),
            },
          ));
      if (response.statusCode != 200) {
        print(response.body);
        throw Exception();
      }
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }

  @override
  Future<List<ContractionSessionModel>> getContractionTimers() async {
    try {
      final response = await client.get(
        Uri.parse(
          getContractionTimersUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return responseJson
            .map<ContractionSessionModel>(
                (e) => ContractionSessionModel.fromJson(e))
            .toList();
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
