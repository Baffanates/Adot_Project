import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/params/params.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/authentication/data/models/log_in_model.dart';
import 'package:adot_mobile/features/authentication/data/models/sign_up_model.dart';
import 'package:adot_mobile/features/authentication/data/models/addtional_vitals_model.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/additional_vitals_usecase.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:http/http.dart' as http;
import 'package:adot_mobile/core/utils/phone_number_convertor.dart';

abstract class AuthenticationRemoteDataSource {
  Future<void> signUp({
    required SignUpParams signUpParams,
  });
  Future<void> verifyOtp(
      {required String phoneNumber,
      required String otp,
      required bool isByEmail,
      required String email,
      required prevPage});
  Future<void> resendOtp(
      {required String phoneNumber,
      required bool isByEmail,
      required String email});
  Future<LoginModel> login({
    required LoginParams loginParams,
  });
  Future<AdditionalVitalsModel> sendAdditionalVitals({
    required AdditionalVitalsParams additionalVitalsParams,
  });
  Future<void> resetPassword(
      {required String password,
      required String phoneNumber,
      required bool isByEmail,
      required String email});
  Future<void> sendOtp(
      {required String phoneNumber,
      required String email,
      required bool isByEmail});
}

class AuthenticationRemoteDataSourceImpl
    implements AuthenticationRemoteDataSource {
  AuthenticationRemoteDataSourceImpl({required this.client});
  http.Client client;
  String? get token => UserSimplePrefernce.getToken();

  String? get userId => UserSimplePrefernce.getUserId();

  @override
  Future<void> signUp({
    required SignUpParams signUpParams,
  }) async {
    try {
      final response = await client.post(
        Uri.parse(
          signUpUrl,
        ),
        body: json.encode({
          'firstName': signUpParams.firstName,
          'lastName': signUpParams.lastName,
          if (signUpParams.phoneNumber != '')
            'phoneNumber': signUpParams.phoneNumber,
          if (signUpParams.email != '') 'email': signUpParams.email,
          'password': signUpParams.password,
        }),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode == 400) {
        throw UserAlreadyRegisteredException();
      } else if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on UserAlreadyRegisteredException catch (e) {
      throw UserAlreadyRegisteredException();
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<LoginModel> login({
    required LoginParams loginParams,
  }) async {
    String? myfcmToken = await FirebaseMessaging.instance.getToken();
    try {
      final response = await client.post(
        Uri.parse(
          loginUrl,
        ),
        body: loginParams.isByEmail
            ? json.encode({
                'password': loginParams.password,
                'deviceToken': myfcmToken,
                'email': loginParams.email
              })
            : json.encode({
                'phoneNumber': loginParams.phoneNumber,
                'password': loginParams.password,
                'deviceToken': myfcmToken
              }),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        final loginModel = LoginModel.fromJson(responseJson);
        UserSimplePrefernce.setVitalsEntered(true);
        UserSimplePrefernce.setToken(loginModel.token);
        UserSimplePrefernce.setUserId(loginModel.id);
        return loginModel;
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
  Future<AdditionalVitalsModel> sendAdditionalVitals(
      {required AdditionalVitalsParams additionalVitalsParams}) async {
    String? myfcmToken = await FirebaseMessaging.instance.getToken();
    try {
      final response = await client.put(
        Uri.parse(
          additionalVitalsUrl,
        ),
        body: json.encode({
          'lastManstrialCycle': additionalVitalsParams.lastMentrualCycle != null
              ? additionalVitalsParams.lastMentrualCycle!.toIso8601String()
              : null,
          'bloodType': additionalVitalsParams.bloodType,
          'dueDate': additionalVitalsParams.dueDate != null
              ? additionalVitalsParams.dueDate!.toIso8601String()
              : null,
          'isDiabetic': additionalVitalsParams.isDiabetic,
          'isHypotensive': additionalVitalsParams.isHypotensive,
          'isHypertensive': additionalVitalsParams.isHypertensive,
          'dateOfBirth': additionalVitalsParams.birthDate!.toIso8601String(),
          'numberofchildren': additionalVitalsParams.numberOfChildren,
          'firstUltrasoundDate': additionalVitalsParams.firstUltraSoundDate !=
                  null
              ? additionalVitalsParams.firstUltraSoundDate!.toIso8601String()
              : null,
          'gestationalAge': additionalVitalsParams.selectedWeek,
          'deviceToken': myfcmToken
        }),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseJson = json.decode(response.body)['data'];
        UserSimplePrefernce.setVitalsEntered(true);

        return AdditionalVitalsModel.fromJson(responseJson);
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
  Future<void> verifyOtp({
    required String phoneNumber,
    required bool isByEmail,
    required String email,
    required String otp,
    required prevPage,
  }) async {
    final String url =
        prevPage == RouteNames.signupRoute ? verifyOtpUrl : resetOtpVerifyUrl;

    try {
      final response = await client.post(
        Uri.parse(url),
        body: isByEmail
            ? json.encode({"email": email, "otpCode": otp})
            : json.encode(
                {"phoneNumber": phoneNumber, "otpCode": otp},
              ),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      final responseJson = json.decode(response.body);

      if (response.statusCode != 200) {
        throw ServerException(errorMessage: responseJson['message']);
      } else if (response.statusCode == 200 &&
          prevPage == RouteNames.signupRoute) {
        final signUpModel = SignUpModel.fromJson(responseJson['data']);
        UserSimplePrefernce.setToken(signUpModel.token);
        UserSimplePrefernce.setUserId(signUpModel.id);
      }
    } on ServerException catch (e) {
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<void> resendOtp(
      {required String phoneNumber,
      required bool isByEmail,
      required String email}) async {
    try {
      final response = await client.post(
        Uri.parse(resendOtpUrl),
        body: isByEmail
            ? json.encode({"email": email})
            : jsonEncode(
                {"phoneNumber": phoneNumber},
              ),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode != 200) {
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
  Future<void> resetPassword(
      {required String password,
      required String phoneNumber,
      required String email,
      required bool isByEmail}) async {
    try {
      final response = await client.post(
        Uri.parse(resetPasswordUrl),
        body: isByEmail
            ? json.encode({"email": email, "newPassword": password})
            : jsonEncode(
                {"newPassword": password, "phoneNumber": phoneNumber},
              ),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode != 200) {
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
  Future<void> sendOtp(
      {required String phoneNumber,
      required String email,
      required bool isByEmail}) async {
    try {
      final response = await client.post(
        Uri.parse(sendOtpUrl),
        body: isByEmail
            ? json.encode({"email": email})
            : jsonEncode(
                {"phoneNumber": phoneNumberConverter(phoneNumber)},
              ),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode != 200) {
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
