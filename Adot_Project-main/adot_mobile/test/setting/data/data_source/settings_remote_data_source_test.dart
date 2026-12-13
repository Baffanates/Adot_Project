import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/settings/data/data_sources/setting_remote_data_source.dart';
import 'package:adot_mobile/features/settings/data/models/user_model.dart';
import 'package:adot_mobile/features/settings/domain/usecases/add_feedback_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/change_password_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../authentication/data/data_sources/authentication_remote_data_source_test.mocks.dart';

// @GenerateNiceMocks()
void main() {
  late MockClient mockClient;
  late SettingRemoteDataSourceImpl settingRemoteDataSourceImpl;
  SharedPreferences.setMockInitialValues({
    'token': 'token',
    "userId": "userId",
  });
  UserSimplePrefernce.init();
  UserModel userModel = UserModel();
  String userString = '''{
    "statusCode": "200",
    "message": "success",
    "data": {
        "user": {
            "_id": "654b795accd4ac5526aa2e5f",
            "firstName": "Tigst",
            "lastName": "Abel",
            "phoneNumber": "+251961565991",
            "role": "Mother",
            "profileImage": "https://res.cloudinary.com/dsfviqyli/image/upload/v1706789612/Adot/Images/2929a917e2d72acf4ed9388f1c3f3555_zyzcmr.jpg",
            "weightData": {
                "trimester1": 145.18,
                "trimester2": 101.43,
                "trimester3": 22
            },
            "trimester": 2,
            "savedInsights": [
                "653fb902f90e937eaafd0d02",
                "652fdd219c2c151341cc09b7",
                "65326c2576bd61e84b00cf61",
                "6540b1ff869ac826f138adf9",
                "6542137090785ac3719ae8f5",
                "653268a276bd61e84b00cf50",
                "6540f57ab4767a45ab2cb39e",
                "652fd6e39c2c151341cc09b1",
                "6540f317b4767a45ab2cb2e5",
                "652fdc899c2c151341cc09b5",
                "65323ace5670b15ecc6e108a",
                "653b76bc939001c963a05dd6"
            ],
            "isDiabetic": false,
            "isHypertensive": true,
            "isHypotensive": true,
            "isVerified": true,
            "isActive": true,
            "createdAt": "2023-11-08T12:04:42.894Z",
            "updatedAt": "2024-04-03T13:08:27.423Z",
            "lastManstrialCycle": "2023-10-19T00:00:00.000Z",
            "weekOfPregnancy": 18,
            "deviceToken": "cRoVgZ8URGGn5GVeN0F5kQ:APA91bGfhVH4NPUVySZQkc2_iu3Zhsyzvum_1Jnz_OfBYfeApLxd0f2CWBk8ZJ5Bn1qEgJjesDPpgsM2HuhAnKjvkvLPPussvH8lI4rrtIR5-CkM5xXInPkbAwLCzxo3_ctL9ZQY8ekK",
            "coin": 470,
            "bloodType": "AB-",
            "dateOfBirth": "1977-02-26T00:00:00.000Z",
            "gestationalAge": 23
        }
    }
}''';
  String exceptionString = '''
                {
                    "statusCode": "400",
                    "message": "Bad request"
                }
              ''';
  setUp(() {
    mockClient = MockClient();
    settingRemoteDataSourceImpl =
        SettingRemoteDataSourceImpl(client: mockClient);
  });

  group('get user profile', () {
    test('should return success', () async {
      when(mockClient.get(Uri.parse(getUserProfileUrl),
              headers: anyNamed('headers')))
          .thenAnswer((realInvocation) async => http.Response(userString, 200));
      final result = await settingRemoteDataSourceImpl.getUserProfile();
      expect(result, isA<UserModel>());
    });
    test('should return failure', () async {
      when(mockClient.get(Uri.parse(getUserProfileUrl),
              headers: anyNamed('headers')))
          .thenAnswer(
              (realInvocation) async => http.Response(exceptionString, 400));

      expect(() async => await settingRemoteDataSourceImpl.getUserProfile(),
          throwsA(isA<Exception>()));
    });
  });
  group('update user profile', () {
    test('should return success', () async {
      when(mockClient.send(any)).thenAnswer((realInvocation) async =>
          http.StreamedResponse(
              Stream.fromIterable([utf8.encode(userString)]), 200));

      final result =
          await settingRemoteDataSourceImpl.updateUserProfile(userModel);
      expect(result, isA<UserModel>());
    });
    test('should return failure', () async {
      when(mockClient.put(Uri.parse(updateUserProfileUrl),
              headers: anyNamed('headers')))
          .thenAnswer(
              (realInvocation) async => http.Response(exceptionString, 400));

      expect(
          () async =>
              await settingRemoteDataSourceImpl.updateUserProfile(userModel),
          throwsA(isA<Exception>()));
    });
  });

  group('change password', () {
    test('should return success', () async {
      when(mockClient.put(Uri.parse(changePasswordUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((realInvocation) async => http.Response('', 200));

      expect(
          () async => await settingRemoteDataSourceImpl.changePassword(
              ChangePasswordParams(
                  oldPassword: 'oldPassword', newPassword: 'newPassword')),
          isA<void>());
    });
    test('should return failure', () async {
      when(mockClient.put(Uri.parse(changePasswordUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer(
              (realInvocation) async => http.Response(exceptionString, 400));

      expect(
          () async => await settingRemoteDataSourceImpl.changePassword(
              ChangePasswordParams(
                  oldPassword: 'oldPassword', newPassword: 'newPassword')),
          throwsA(isA<Exception>()));
    });
  });

  group('delete user', () {
    test('should return success', () async {
      when(mockClient.delete(
        Uri.parse(deleteAccountUrl),
        headers: anyNamed('headers'),
      )).thenAnswer((realInvocation) async => http.Response('', 200));

      expect(() async => await settingRemoteDataSourceImpl.deleteAccount(),
          isA<void>());
    });
    test('should return failure', () async {
      when(mockClient.delete(
        Uri.parse(deleteAccountUrl),
        headers: anyNamed('headers'),
      )).thenAnswer(
          (realInvocation) async => http.Response(exceptionString, 400));

      expect(() async => await settingRemoteDataSourceImpl.deleteAccount(),
          throwsA(isA<Exception>()));
    });
  });

  group('logout user', () {
    test('should return success', () async {
      when(mockClient.delete(
        Uri.parse(logoutUrl),
        headers: anyNamed('headers'),
      )).thenAnswer((realInvocation) async => http.Response('', 200));

      expect(
          () async => await settingRemoteDataSourceImpl.logout(), isA<void>());
    });
    test('should return failure', () async {
      when(mockClient.delete(
        Uri.parse(deleteAccountUrl),
        headers: anyNamed('headers'),
      )).thenAnswer(
          (realInvocation) async => http.Response(exceptionString, 400));

      expect(() async => await settingRemoteDataSourceImpl.logout(),
          throwsA(isA<Exception>()));
    });
  });
  group('add feedback', () {
    test('should return success', () async {
      when(mockClient.post(Uri.parse(feedbackUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((realInvocation) async => http.Response('', 200));

      expect(
          () async => await settingRemoteDataSourceImpl
              .addFeedback(FeedbackParam(feedback: '', rating: 4)),
          isA<void>());
    });
    test('should return failure', () async {
      when(mockClient.post(
        Uri.parse(feedbackUrl),
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer(
          (realInvocation) async => http.Response(exceptionString, 400));

      expect(
          () async => await settingRemoteDataSourceImpl
              .addFeedback(FeedbackParam(feedback: '', rating: 4)),
          throwsA(isA<Exception>()));
    });
  });
}
