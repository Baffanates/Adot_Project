import 'dart:convert';

import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/contraction_timer/data/models/contraction_session_model.dart';
import 'package:adot_doctor/features/contraction_timer/data/models/contraction_timer_model.dart';
import 'package:adot_doctor/features/contraction_timer/domain/usecases/get_contraction_timers_usecase.dart';
import 'package:http/http.dart' as http;

abstract class ContractionTimerRemoteDataSource {
  Future<List<ContractionSessionModel>> getContractionTimers(
      ContractionParams params);
}

class ContractionTimerRemoteDataSourceImpl
    implements ContractionTimerRemoteDataSource {
  String? get token => UserSimplePrefernce.getToken();
  String? get userId => UserSimplePrefernce.getUserId();

  final http.Client client;

  ContractionTimerRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ContractionSessionModel>> getContractionTimers(
      ContractionParams params) async {
    try {
      final response = await client.get(
        Uri.parse(
          '$contractionUrl${params.patientId}',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }

      final responseJson = json.decode(response.body)['data'];
      return responseJson
          .map<ContractionSessionModel>(
              (e) => ContractionSessionModel.fromJson(e))
          .toList();
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      print("Error: $e");
      throw Exception();
    }
  }
}

// Contraction dummy list

// List<ContractionSessionModel> contractionSessions = [
//   ContractionSessionModel(
//     startTime: DateTime.now().subtract(const Duration(hours: 2)),
//     endTime: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
//     contractions: [
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//     ],
//     averageDuration: 1,
//     averageFrequency: 1,
//     totalContractions: 3,
//   ),
//   ContractionSessionModel(
//     startTime: DateTime.now().subtract(const Duration(hours: 2)),
//     endTime: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
//     contractions: [
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//     ],
//     averageDuration: 1,
//     averageFrequency: 1,
//     totalContractions: 3,
//   ),
//   ContractionSessionModel(
//     startTime: DateTime.now().subtract(const Duration(hours: 2)),
//     endTime: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
//     contractions: [
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//     ],
//     averageDuration: 1,
//     averageFrequency: 1,
//     totalContractions: 3,
//   ),
//   ContractionSessionModel(
//     startTime: DateTime.now().subtract(const Duration(hours: 2)),
//     endTime: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
//     contractions: [
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//     ],
//     averageDuration: 1,
//     averageFrequency: 1,
//     totalContractions: 3,
//   ),
//   ContractionSessionModel(
//     startTime: DateTime.now().subtract(const Duration(hours: 2)),
//     endTime: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
//     contractions: [
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//       ContractionTimerModel(
//           startTime: DateTime.now().subtract(const Duration(minutes: 10)),
//           endTime: DateTime.now().subtract(const Duration(minutes: 9))),
//     ],
//     averageDuration: 1,
//     averageFrequency: 1,
//     totalContractions: 3,
//   ),
// ];
