import 'dart:convert';
import 'dart:io';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/settings/data/models/user_model.dart';
import 'package:adot_mobile/features/settings/domain/usecases/add_feedback_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/change_password_usecase.dart';
import 'package:http/http.dart' as http;

abstract class SettingRemoteDataSource {
  Future<UserModel> getUserProfile();
  Future<UserModel> updateUserProfile(UserModel user);
  Future<void> changePassword(ChangePasswordParams params);
  Future<void> logout();
  Future<void> deleteAccount();
  Future<void> addFeedback(FeedbackParam params);
}

class SettingRemoteDataSourceImpl implements SettingRemoteDataSource {
  http.Client client;
  SettingRemoteDataSourceImpl({required this.client});
  String? get token => UserSimplePrefernce.getToken();

  String? get userId => UserSimplePrefernce.getUserId();
  @override
  Future<UserModel> getUserProfile() async {
    try {
      final response = await client.get(
        Uri.parse(
          getUserProfileUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data']['user'];
        return UserModel.fromJson(responseJson);
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<UserModel> updateUserProfile(UserModel user) async {
    try {
      var request =
          http.MultipartRequest('PUT', Uri.parse(updateUserProfileUrl));
      request.headers.addAll({
        "Content-Type": "multiport/form-data",
        "Authorization": 'Bearer $token'
      });
      if (user.firstName != null) {
        request.fields['firstName'] = user.firstName!;
      }
      if (user.lastName != null) {
        request.fields['lastName'] = user.lastName!;
      }
      if (user.profileImage != null &&
          user.profileImage != '' &&
          !user.profileImage!.contains("http")) {
        var file = http.MultipartFile.fromBytes(
          "file",
          File(user.profileImage!).readAsBytesSync(),
          filename: user.profileImage!,
        );
        request.files.add(file);
      }
      if (user.lastMenstrualCycle != null) {
        request.fields['lastManstrialCycle'] =
            user.lastMenstrualCycle!.toIso8601String();
      }
      if (user.bloodType != null) {
        request.fields['bloodType'] = user.bloodType!;
      }
      if (user.dueDate != null) {
        request.fields['dueDate'] = user.dueDate!.toIso8601String();
      }
      if (user.score != null) {
        request.fields['userScore'] = user.score!.toString();
      }
      if (user.firstUltraSoundDate != null) {
        request.fields['firstUltrasoundDate'] =
            user.firstUltraSoundDate!.toString();
      }
      if (user.gestationalAge != null) {
        request.fields['gestationalAge'] = user.gestationalAge.toString();
      }

      final response = await client.send(request);
      final res = await http.Response.fromStream(response);
      if (res.statusCode == 200) {
        final responseJson = json.decode(res.body)['data'];
        return UserModel.fromJsonForUpdate(responseJson);
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<void> changePassword(ChangePasswordParams params) async {
    try {
      final response = await http.put(
        Uri.parse(
          changePasswordUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          "oldPassword": params.oldPassword,
          "newPassword": params.newPassword
        }),
      );
      if (response.statusCode != 200) {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<void> deleteAccount() async {
    try {
      final response = await http.delete(
        Uri.parse(
          deleteAccountUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        _cleanUserPrefrence();
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<void> logout() async {
    try {
      final response = await http.delete(
        Uri.parse(
          logoutUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      _cleanUserPrefrence();
      if (response.statusCode != 200) {
        throw ServerException();
      }
    } catch (e) {
      _cleanUserPrefrence();
      throw ServerException();
    }
  }

  void _cleanUserPrefrence() {
    UserSimplePrefernce.setToken('');
    UserSimplePrefernce.setUserId('');
    UserSimplePrefernce.setVitalsEntered(false);
  }

  @override
  Future<void> addFeedback(FeedbackParam params) async {
    try {
      final response = await http.post(
        Uri.parse(
          feedbackUrl,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          "feedback": params.feedback,
          "rating": params.rating,
          "isAnonymous": false
        }),
      );
      if (response.statusCode != 200) {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }
}
