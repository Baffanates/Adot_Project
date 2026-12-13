import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/dashboard/data/models/did_you_know_model.dart';
import 'package:adot_mobile/features/dashboard/data/models/pregnancy_data_model.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/did_you_know.dart';
import 'package:http/http.dart' as http;

abstract class DashboardRemoteDataSource {
  Future<PregnancyDataModel> getPregnancyData();
  Future<DidYouKnowEntity> getDidYouKnow();
  Future<DidYouKnowEntity> getDidYouKnowByDay(int day);
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final http.Client client;

  String? get token => UserSimplePrefernce.getToken();

  String? get userId => UserSimplePrefernce.getUserId();

  DashboardRemoteDataSourceImpl({required this.client});
  @override
  Future<PregnancyDataModel> getPregnancyData() async {
    try {
      final response = await client.get(
        Uri.parse(
          pregnancyDataUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return PregnancyDataModel.fromJson(responseJson);
      } else {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<DidYouKnowEntity> getDidYouKnow() async {
    try {
      final response = await client.get(
        Uri.parse(
          didYouKnowUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return DidYouKnowModel.fromJson(responseJson);
      } else {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<DidYouKnowEntity> getDidYouKnowByDay(int day) async {
    try {
      final response = await client.get(
        Uri.parse(
          didYouKnoByDayUrl + "/$day",
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return DidYouKnowModel.fromJson(responseJson);
      } else {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException();
    }
  }
}
