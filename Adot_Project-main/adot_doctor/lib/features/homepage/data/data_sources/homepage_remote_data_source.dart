import 'dart:convert';

import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/homepage/data/models/homepage_model.dart';
import 'package:adot_doctor/features/homepage/domain/usecases/get_homepage_info_usecase.dart';
import 'package:http/http.dart' as http;

abstract class HomePageRemoteDataSource {
  Future<HomepageModel> getHomePageInfo(HomePageParams params);
}

class HomePageRemoteDataSourceImpl implements HomePageRemoteDataSource {
  String? get token => UserSimplePrefernce.getToken();
  String? get userId => UserSimplePrefernce.getUserId();

  final http.Client client;

  HomePageRemoteDataSourceImpl({required this.client});

  @override
  Future<HomepageModel> getHomePageInfo(HomePageParams params) async {
    try {
      final response = await client.get(
        Uri.parse(
          '$contractionUrl',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return HomepageModel.fromJson(responseJson);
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
