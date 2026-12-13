import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/insight/data/models/category_model.dart';
import 'package:adot_mobile/features/insight/data/models/insight_model.dart';
import 'package:adot_mobile/features/insight/data/models/topic_model.dart';
import 'package:adot_mobile/features/insight/domain/usecases/active_channels_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_insights_by_topic_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_searched_insights_usecase.dart';
import 'package:adot_mobile/features/insight/domain/usecases/get_single_insight_usecase.dart';
import 'package:http/http.dart' as http;

abstract class InsightRemoteDataSource {
  Future<List<TopicModel>> getRecentActiveChannels(
      {required ActiveChannelsParams activeChannelsParams});
  Future<List<CategoryModel>> getAllCategories();
  Future<TopicModel> getInsightsByTopic({
    required InsightParms insightParms,
  });
  Future<InsightModel> getSingleInsight({
    required SingleInsightParams insightParms,
  });

  Future<List<InsightModel>> getTodaysInsights();
  Future<List<InsightModel>> getSavedInsights();
  Future<List<InsightModel>> getSearchedInsights(SearchParams params);
  Future<void> saveInsight({
    required SingleInsightParams insightParms,
  });
  Future<void> markAsRead({
    required SingleInsightParams insightParms,
  });
}

class InsightRemoteDataSourceImpl implements InsightRemoteDataSource {
  String? get token => UserSimplePrefernce.getToken();

  String? get userId => UserSimplePrefernce.getUserId();

  final http.Client client;

  InsightRemoteDataSourceImpl({required this.client});

  @override
  Future<List<TopicModel>> getRecentActiveChannels(
      {required ActiveChannelsParams activeChannelsParams}) async {
    try {
      final response = await client.get(
        Uri.parse(
          '$getRecentInsights/${activeChannelsParams.threshold}',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return responseJson
            .map<TopicModel>((category) => TopicModel.fromJson(category))
            .toList();
      } else {
        print(response.body);
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }

  @override
  Future<List<CategoryModel>> getAllCategories() async {
    try {
      final response = await client.get(
        Uri.parse(
          getCategoriesUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return responseJson
            .map<CategoryModel>((category) => CategoryModel.fromJson(category))
            .toList();
      } else {
        print(response.body);
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }

  @override
  Future<TopicModel> getInsightsByTopic({
    required InsightParms insightParms,
  }) async {
    try {
      final response = await client.get(
        Uri.parse(
          '$getInsightsByTopicUrl/${insightParms.topidId}/',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return TopicModel.fromJsonForSingleTopic(responseJson);
      } else {
        print(response.body);
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }

  @override
  Future<InsightModel> getSingleInsight({
    required SingleInsightParams insightParms,
  }) async {
    try {
      final response = await client.get(
        Uri.parse(
          '$getInsightUrl/${insightParms.insightId}/',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return InsightModel.fromJson(responseJson['insight'],
            isSavedJson: responseJson['isSaved'],
            nextInsights: responseJson['nextInsights'],
            isRead: responseJson['isRead']);
      } else {
        print(response.body);
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }

  @override
  Future<List<InsightModel>> getTodaysInsights() async {
    try {
      final response = await client.get(
        Uri.parse(
          getTodaysInsightUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return responseJson
            .map<InsightModel>((category) => InsightModel.fromJson(category))
            .toList();
      } else {
        print(response.body);
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }

  @override
  Future<List<InsightModel>> getSavedInsights() async {
    try {
      final response = await client.get(
        Uri.parse(
          getSavedInsightsUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return responseJson
            .map<InsightModel>((category) => InsightModel.fromJson(category))
            .toList();
      } else {
        print(response.body);
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }

  @override
  Future<List<InsightModel>> getSearchedInsights(SearchParams params) async {
    try {
      final String url;
      switch (params.insightType) {
        case 'saved':
          url = searchSavedInsightsUrl;
          break;
        case 'all':
          url = getSearchedInsightsUrl;
          break;
        default:
          url = searchTodaysInsightsUrl;
      }
      print(url);
      final response = await client.get(
        Uri.parse(
          '$url${params.searchQuery}',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        return responseJson
            .map<InsightModel>((category) => InsightModel.fromJson(category))
            .toList();
      } else {
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }

  @override
  Future<void> saveInsight({required SingleInsightParams insightParms}) async {
    try {
      final response = await client.put(
        Uri.parse(
          additionalVitalsUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'savedInsightId': insightParms.insightId,
        }),
      );
      if (response.statusCode != 200) {
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }

  @override
  Future<void> markAsRead({required SingleInsightParams insightParms}) async {
    print(insightParms.insightId);
    try {
      final response = await client.get(
          Uri.parse(
            '$markAsReadInsightsUrl/${insightParms.insightId}',
          ),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          });
      if (response.statusCode != 200) {
        throw ServerException();
      }
    } catch (e) {
      print("Error: $e");
      throw ServerException();
    }
  }
}
